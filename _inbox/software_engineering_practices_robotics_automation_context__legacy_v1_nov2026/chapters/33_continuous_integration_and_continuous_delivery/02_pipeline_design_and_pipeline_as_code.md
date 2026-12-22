## Pipeline Design and Pipeline as Code


### Overview

A **pipeline** is the automated set of jobs, ordered or arranged as a dependency graph, that takes a change from commit to a verified, releasable artifact and, optionally, into deployed environments. **Pipeline design** decides which checks run, in what order, on what infrastructure, on which triggering events, and with what pass/fail policy. **Pipeline as Code (PaC)** defines the pipeline in text files kept under version control next to the source, so the pipeline is reviewed, versioned, tested, and reproduced like any other software.

Continuous Integration (CI) merges work into a shared mainline frequently and verifies each merge automatically. Continuous Delivery (CD) keeps every verified change in a releasable state with an automated path to deployment. The pipeline is the machinery that implements both.

In robotics and automation, pipeline design is harder than in typical web delivery for these reasons:

- **Heterogeneous targets.** One codebase may produce x86-64 simulation builds, ARM64 edge-computer images, microcontroller firmware, and cloud services.
- **Scarce physical resources.** Hardware-in-the-Loop (HIL) benches, GPU simulation nodes, and test robots are limited and stateful, so they need scheduling, locking, and safe-state cleanup.
- **Long and expensive verification.** Simulation campaigns and soak tests take hours, so they need tiered placement rather than running on every commit.
- **Safety and compliance evidence.** The pipeline must produce traceable, tamper-evident evidence, and its own definition becomes part of that evidence.
- **Long-lived fielded versions.** Robots in the field run old releases for years, so the pipeline that built a release must be reproducible later.
- **Privileged access.** The pipeline can reach signing keys, registries, and fleets of physical machines, so its definition is a security-critical asset.

**Key Points**

- A good pipeline is a *graph of fast-to-slow, cheap-to-expensive checks*, arranged so that failures surface as early and as cheaply as possible.
- Only jobs on the **critical path** determine total pipeline latency. Shortening other jobs does not help latency.
- Pipeline as Code makes the pipeline reviewable and reproducible per commit, but it also lets any contributor change the rules of verification. Governance (ownership, review, pinned dependencies) is therefore part of the design.
- Keep pipeline definitions thin and put real logic in versioned scripts that run identically on a laptop and on a runner.
- Treat the pipeline itself as software: lint it, unit test its scripts, apply policy checks, version shared templates, and roll out changes gradually.
- Build artifacts once and promote the same immutable artifact through environments.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Pipeline | The complete automated workflow triggered by an event, composed of jobs |
| Stage | A named phase grouping jobs, used on some platforms (GitLab CI, Jenkins, Azure Pipelines) |
| Job | A unit of work that runs on one runner and succeeds or fails as a whole |
| Step | A single command or action inside a job |
| Runner / agent | The machine, container, or VM that executes a job |
| Executor | The mechanism a runner uses to run jobs (shell, container, virtual machine, Kubernetes pod) |
| Trigger | An event that starts a pipeline: push, pull request, tag, schedule, manual dispatch, or upstream completion |
| DAG (directed acyclic graph) | A dependency graph of jobs with no cycles, in which a job starts when its declared dependencies finish |
| Critical path | The longest dependency chain, by duration, through the job graph. It sets the minimum pipeline latency |
| Fan-out / fan-in | Splitting work into parallel jobs, then joining their results at a gate or aggregation job |
| Matrix | A construct that expands one job definition across combinations of parameters, such as CPU architecture and OS version |
| Artifact | An output file or set of files saved from a job and passed to later jobs or kept as evidence |
| Cache | Reusable intermediate data (dependencies, compiler output) that speeds later runs but is never required for correctness |
| Quality gate | An automated pass/fail criterion that must hold before a change advances |
| Approval gate | A manual authorization step before a protected action such as production rollout |
| Environment | A named deployment target with its own rules and credentials, such as staging or production |
| Pipeline as Code | Defining the pipeline in version-controlled text files |
| Declarative pipeline | A definition that states what stages and jobs exist, leaving execution to the platform |
| Scripted pipeline | A definition written as a general-purpose program that controls flow imperatively |
| Reusable workflow / template | A shared, parameterized pipeline fragment included by many repositories |
| Shared library | Reusable pipeline code distributed as a versioned library (Jenkins uses this term) |
| Dynamic (child) pipeline | A pipeline whose definition is generated at run time and executed as a sub-pipeline |
| Merge queue | A mechanism that tests each change on top of the current mainline plus queued changes before merging |
| Idempotent job | A job that can run repeatedly with the same inputs and yield the same result without harmful side effects |
| Hermetic build | A build whose output depends only on declared inputs, not on ambient machine state |
| Ephemeral runner | A runner created for one job and destroyed afterward, so no state leaks between runs |
| Resource lock | A mutual-exclusion mechanism ensuring only one job at a time uses a scarce resource such as a HIL bench |
| HIL / SIL | Hardware-in-the-Loop: real hardware attached to a simulated environment. Software-in-the-Loop: production software against a fully simulated plant |
| Flaky test | A test that sometimes passes and sometimes fails on the same code |
| Provenance | Verifiable metadata about how, where, and from what inputs an artifact was built |
| SBOM | Software Bill of Materials: a machine-readable inventory of components in an artifact |

### Anatomy of a Pipeline

Most platforms use a hierarchy of nested concepts. Names differ, but the structure is similar.

| Level | Purpose | GitHub Actions | GitLab CI/CD | Jenkins (declarative) |
| --- | --- | --- | --- | --- |
| Definition file | The pipeline source | `.github/workflows/*.yml` | `.gitlab-ci.yml` | `Jenkinsfile` |
| Pipeline | One execution | Workflow run | Pipeline | Build / run |
| Grouping | Ordered phases | (no stages; use `needs`) | `stages` | `stage` |
| Unit of scheduling | Work on one runner | `jobs.<id>` | Job | `stage` with an `agent`, or a parallel branch |
| Smallest action | One command | `steps` | `script` lines | `steps` |
| Execution host | Where it runs | `runs-on` label | `tags` | `agent { label ... }` |
| Reuse unit | Shared logic | Reusable workflow, composite action | `include`, `extends`, components | Shared library |

#### Job Contract

Every job should honor a small contract so the pipeline stays predictable:

- **Declared inputs.** It consumes only checked-out source, declared artifacts, declared variables, and pinned tool images.
- **Declared outputs.** Reports, binaries, and logs are saved as artifacts with explicit retention.
- **Meaningful exit codes.** Zero means success, nonzero means failure. Advisory results use an explicit non-blocking mechanism rather than ignoring failures.
- **Bounded runtime.** Every job has a timeout so a hung simulation or stuck bench cannot block a runner indefinitely.
- **Idempotent and clean.** Re-running a job does not depend on leftovers from earlier runs. Jobs that touch hardware return it to a safe state even on failure.
- **Observable.** Logs are readable, and structured results (JUnit XML, JSON) are produced for machine consumption.

### Design Principles

| Principle | Meaning | Robotics implication |
| --- | --- | --- |
| Fail fast, fail cheap | Run quick, high-yield checks before slow, costly ones | Lint and unit tests before simulation; simulation before HIL; HIL before field trials |
| Build once, promote | Create artifacts once and move the same bits through environments | The binary that passed the HIL bench is the binary flashed to the fleet |
| Optimize the critical path | Shorten only the longest chain; parallelize everything else | Run unit tests alongside simulation, not before it |
| Tier by trigger | Match depth of verification to the event | Fast subset on pull requests; full campaigns on mainline or nightly |
| Deterministic by design | Same inputs give same results | Pin toolchains and images by digest, seed random generators, use simulated time |
| Single path to production | One automated route, no side doors | A manual hotfix on a robot must still come from a pipeline-built artifact |
| Isolate scarce resources | Serialize and schedule access to benches and robots | Use runner labels and resource locks; reset to a safe state after every job |
| Make results unambiguous | Few required checks, clear ownership of failures | Use one aggregate gate job as the required status check |
| Idempotent, restartable jobs | Re-running is always safe | Flashing and test setup must tolerate repeats |
| Least privilege | Each job gets only the permissions and secrets it needs | Signing keys and fleet credentials are available only to protected release jobs |
| Keep logic in scripts | Orchestration in YAML, behavior in versioned scripts | Developers can reproduce any CI step locally |
| Fast feedback on the author | Failure messages reach the right person quickly | Notify the author, link the failing log, attach artifacts |
| Cache for speed, never for correctness | A cold cache must still produce a correct result | Compiler caches improve times but cannot change outputs |
| Measure the pipeline | Track duration, queue time, flake rate, and success rate | Use data to decide where to add parallelism or bench capacity |
| Design for change | The pipeline will evolve | Version shared templates; test pipeline changes before wide rollout |

### Design Workflow

A repeatable way to design or redesign a pipeline:

1. **Map the value stream.** Trace the path from commit to fleet, recording duration and waiting time for each step. Waiting (queues, manual handoffs) is often larger than working time.
2. **Inventory the risks.** List the failure modes and hazards the pipeline must guard against, such as interface breakage, timing regressions, safety-function defects, and supply-chain compromise.
3. **Classify each check.** Record its cost (time, compute, scarce hardware), determinism, defect-detection yield, and required resources.
4. **Assign checks to tiers.** Place each check at the cheapest tier that still catches the defect class it targets.
5. **Define the job graph.** Declare dependencies, parallel branches, and fan-in gates.
6. **Define artifact flow.** Decide what each job produces, how it is versioned, and which jobs consume it.
7. **Define environments and approvals.** Name the environments, who may promote into each, and what evidence is required.
8. **Define failure policy per job.** Choose blocking, advisory, quarantined, or retried on infrastructure failure only.
9. **Define triggers and concurrency.** Decide which events start which pipeline and how superseded runs are cancelled.
10. **Encode, test, and roll out.** Implement as code, validate it, introduce it incrementally, then measure and tune.

#### Verification Tiers

| Tier | Trigger | Typical time target | Typical contents |
| --- | --- | --- | --- |
| 0: Local | Developer machine or pre-commit hook | Seconds | Formatting, lint, fast unit tests |
| 1: Pull request | PR opened or updated | Roughly 10 to 20 minutes | Static analysis, affected-package build, unit and component tests, simulation smoke scenarios |
| 2: Mainline | Merge to the default branch | Under about an hour | Full multi-architecture builds, full simulation regression, packaging, signing, SBOM, HIL smoke tests |
| 3: Scheduled | Nightly or weekly | Hours | Long simulation campaigns, soak tests, fuzzing, full HIL suites, performance benchmarks, dependency vulnerability rescans |
| 4: Release | Version tag | Variable | Evidence bundle assembly, staging fleet deployment, approval, ring-based rollout |

Time targets are common guidance rather than standards. Choose values from your own team's feedback needs.

### Pipeline Topologies and Patterns

#### Dependency Graphs

A pipeline modeled as a DAG lets independent jobs run concurrently and lets each job start as soon as its own dependencies finish. Platforms with explicit stages run all jobs of a stage before the next stage unless a dependency keyword (GitLab's `needs`, GitHub's `needs`, Azure's `dependsOn`) relaxes this.

```mermaid
flowchart LR
    L["lint (2 min)"] --> P["package (3 min)"]
    B["build (8 min)"] --> U["unit tests (6 min)"]
    B --> S["simulation (20 min)"]
    U --> P
    S --> P
    P --> H["HIL tests (25 min)"]
    H --> R["release candidate"]
```

The longest chain is build, simulation, package, HIL (8 + 20 + 3 + 25 = 56 minutes). That chain is the critical path. The unit test job has 14 minutes of *slack*, because it can take up to 20 minutes without delaying anything.

#### Common Patterns

| Pattern | Description | Typical use |
| --- | --- | --- |
| Linear stages | Each stage waits for the previous one | Simple projects; easy to reason about, but slow |
| DAG with `needs` | Jobs start when their own dependencies finish | Reducing latency without changing job contents |
| Fan-out / fan-in | Parallel shards or matrix jobs joined by an aggregate gate | Test sharding, multi-architecture builds |
| Matrix build | One definition expanded over parameters | amd64 and arm64, multiple ROS distributions, multiple hardware revisions |
| Aggregate gate job | One job that depends on all required jobs and fails if any failed or was skipped | A single required status check for branch protection |
| Selective (change-based) execution | Run only jobs affected by the changed paths or packages | Large monorepos with many packages |
| Dynamic child pipeline | A generator job emits the pipeline definition for a child pipeline | Per-package jobs derived from a dependency graph |
| Parent-child / multi-project | Pipelines trigger other pipelines | Firmware repo triggers an integration repo's pipeline |
| Promotion pipeline | A release pipeline consumes already-built artifacts and moves them through environments | Staging, pilot ring, production ring |
| Merge queue validation | Test on top of the queued mainline state before merging | Avoiding two individually green changes breaking each other |
| Quarantine lane | Known-flaky tests run non-blocking with an owner and deadline | Preserving gate credibility while fixing flakes |
| Scheduled deep verification | A separate pipeline on a timer for long-running checks | Soak testing, fuzzing, nightly HIL |

#### Failure Policies

| Policy | Behavior | When to use |
| --- | --- | --- |
| Blocking | Failure stops the pipeline and blocks merge or release | Safety checks, builds, core tests |
| Advisory | Failure is reported but does not block (`allow_failure` on GitLab, `continue-on-error` on GitHub) | New checks being trialed, informational metrics |
| Quarantined | Flaky test moved to a non-blocking job with an owner and expiry | Temporary containment |
| Retried on infrastructure failure | Automatic rerun only when the cause is runner or network failure | Runner crashes, preempted machines |
| Manual | Waits for a human to start or approve | Production rollout, risky operations |

### Pipeline Design Mathematics

#### Fail-Fast Ordering

Suppose checks run in sequence and the pipeline stops at the first failure. Let check $i$ cost $c_i$ and let $p_i$ be the probability that it detects a problem and halts the run. The expected cost of one run is:

$$E[C] = c_1 + (1-p_1)c_2 + (1-p_1)(1-p_2)c_3 + \dots$$

If detections are independent, expected cost is minimized by ordering checks by ascending $c_i/p_i$.

**Example**

Check A costs 1 minute with $p=0.25$, check B costs 8 minutes with $p=0.4$, and check C costs 45 minutes with $p=0.15$. Their ratios $c/p$ are 4, 20, and 300.

- Order A, B, C: $E[C] = 1 + 0.75 \times 8 + 0.75 \times 0.6 \times 45 = 27.25$ minutes.
- Order C, B, A: $E[C] = 45 + 0.85 \times 8 + 0.85 \times 0.6 \times 1 \approx 52.31$ minutes.

Real checks are correlated, so treat the ratio as a heuristic. The takeaway is to place cheap, high-yield checks first.

#### Critical Path Latency

If every job runs as soon as its dependencies finish and enough runners exist, pipeline latency equals the longest weighted path through the DAG:

$$T_{\text{pipeline}} = \max_{\text{paths } \pi} \sum_{j \in \pi} t_j$$

For the graph above, strict stage ordering (lint, build, then unit and simulation, then package, then HIL) gives $2 + 8 + 20 + 3 + 25 = 58$ minutes, while the DAG gives 56. The saving is small here, but it grows with the number of independent branches. Reducing unit-test time changes nothing, whereas a shorter simulation or HIL job shortens the whole pipeline.

#### Sharding and Amdahl's Law

If a fraction $f$ of a job's time is parallelizable across $k$ shards, the speedup is bounded by:

$$S(k) = \frac{1}{(1-f) + f/k}$$

With $f = 0.9$, four shards give $S = 1/(0.1 + 0.225) \approx 3.08$ and eight shards give $S \approx 4.71$. The serial portion (checkout, environment startup, result merging) caps the benefit, and per-shard overhead can make additional shards counterproductive. Balance shard durations, because the slowest shard sets the stage time.

#### Cache Effectiveness

With cache hit rate $h$, hit duration $t_{\text{hit}}$, and miss duration $t_{\text{miss}}$, the expected duration is:

$$T_{\text{eff}} = h\,t_{\text{hit}} + (1-h)\,t_{\text{miss}}$$

If a compile takes 4 minutes with a warm cache and 18 minutes cold, and $h = 0.8$, then $T_{\text{eff}} = 0.8 \times 4 + 0.2 \times 18 = 6.8$ minutes. Keys that change too often (for example, one that includes the commit hash with no fallback) lower $h$ sharply. Use a restore-key fallback so a nearby older cache still helps.

#### Retry Economics

If a job fails spuriously with probability $q$ per attempt, independently, then after $r$ automatic retries the probability of a spurious failure is $q^{r+1}$. With $q = 0.05$ and $r = 1$, that falls to $0.0025$. Retries also hide real intermittent defects and consume scarce bench time, so restrict them to classified infrastructure failures.

#### Scarce Resource Capacity

For arrival rate $\lambda$ of jobs, service rate $\mu$ per bench, and $c$ benches, utilization is:

$$\rho = \frac{\lambda}{c\mu}$$

If 9 HIL jobs arrive per hour and each bench completes 3 per hour (20 minutes per job), then 3 benches give $\rho = 1.0$ (queues grow without bound) and 4 benches give $\rho = 0.75$. Queue waiting time rises steeply as $\rho$ approaches 1. Keep headroom, and move heavy suites off the pull-request path.

### Triggers and Pipeline Selection

Different events deserve different pipelines.

```mermaid
flowchart TD
    E["Repository event"] --> Q{"Event type"}
    Q -->|pull request| T1["Tier 1: fast PR pipeline"]
    Q -->|merge to default branch| T2["Tier 2: full mainline pipeline"]
    Q -->|schedule| T3["Tier 3: nightly deep verification"]
    Q -->|version tag| T4["Tier 4: release pipeline"]
    Q -->|manual dispatch| M["Parameterized ad hoc run"]
    T2 --> A["Signed artifacts and evidence"]
    T4 --> A
```

| Trigger | Typical use | Design notes |
| --- | --- | --- |
| Push to branch | Feedback on work in progress | Often limited to lint and build; avoid duplicate runs when a PR already exists |
| Pull / merge request | Gate before merge | Use concurrency control to cancel superseded runs |
| Merge queue | Validate the combined state | Pipeline must accept the platform's merge-queue event type |
| Merge to default branch | Produce release candidates | Build and sign artifacts here, not on PRs |
| Tag | Release | Release pipelines should consume artifacts built earlier whenever possible |
| Schedule | Long-running verification | Report failures to an owner; do not leave nightly failures unattended |
| Manual dispatch | Re-run, debug, or release | Parameters must be validated, and manual runs must not bypass protected controls |
| Upstream pipeline completion | Cross-repository dependencies | Pass the exact upstream artifact reference, not "latest" |

#### Path Filtering Cautions

Running only what a change affects saves time, but filtering has traps:

- A workflow-level path filter on some platforms means the workflow does not run at all, so a *required* status check from that workflow never reports and can block merging. Prefer an always-running aggregate gate job that decides internally which jobs to skip, or check the platform's documentation for the supported behavior.
- Global changes (toolchain, shared messages, pipeline definition, Docker images) must select everything.
- Dependency-aware selection needs the package dependency graph: a change to a library must also test its dependents.

### Robotics-Specific Design Concerns

| Concern | Design response |
| --- | --- |
| Multi-architecture targets | Matrix over architectures with native runners where available; treat emulated runs as functional checks, not timing evidence |
| Cross-compilation | Provide a pinned builder image containing the toolchain and sysroot; build that image through its own pipeline |
| HIL bench scheduling | Dedicated runner labels, a resource lock per bench, and `after` cleanup that returns actuators to a safe state |
| Bench safety | The bench has its own emergency stop and safe-state logic that does not depend on the pipeline |
| Untrusted code and hardware | Never run untrusted fork code on runners attached to hardware or secrets |
| Simulation determinism | Seed random generators, use simulated time, pin simulator and world versions, define quantitative pass criteria |
| GPU and heavy simulation | Separate runner pool; schedule full campaigns on mainline or nightly, and a short smoke set on PRs |
| Large data artifacts | Recorded sensor logs and datasets belong in artifact or object storage with versioned references, not in CI caches |
| Timing evidence | Attach worst-case execution time and jitter measurements to timing-critical requirements |
| Config and calibration data | Validate parameter files (schema, ranges, safety limits) in the pipeline before they reach a robot |
| Fleet rollout | Treat ring-based rollout as pipeline stages gated by fleet health telemetry |
| Release evidence | Produce a bundle (test reports, traceability export, SBOM, signatures, pipeline version) as a pipeline output |
| Long-lived releases | Release branches carry their own pipeline definition so old versions can be rebuilt and patched |
| Safety-rated changes | Classify changes by risk; changes to safety functions use a stricter path with extra gates and independent review |

### Pipeline as Code

#### Principles

- **Single source of truth.** The pipeline definition in the repository is authoritative. Configuration edited only in a web UI is invisible to review and cannot be reproduced.
- **Versioned with the code.** The pipeline definition at a given commit builds that commit. Rebuilding an old release uses its original pipeline.
- **Reviewed like code.** Pipeline changes go through pull requests, with owners required for sensitive files.
- **Reproducible.** Builder images, tool versions, and shared templates are pinned to immutable references.
- **Portable and locally runnable.** Core build and test commands are scripts that run the same locally and in CI.
- **Modular.** Common logic is factored into shared, versioned templates or libraries.
- **Testable.** The definition and its scripts are linted, unit tested, and policy-checked.
- **Least privilege.** Permissions and secrets are declared per job.
- **Observable.** Pipelines emit durations, results, and evidence in machine-readable form.

The next diagram shows the layers involved.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" width="820" height="310" role="img" aria-labelledby="pacTitle">
<title id="pacTitle">Pipeline as Code Architecture (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#35507a">Pipeline as Code Architecture (svg_diagram)</text>
<rect x="20" y="60" width="210" height="80" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="125" y="88" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Application repository</text>
<text x="125" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">pipeline definition</text>
<text x="125" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">CI scripts and thresholds</text>
<rect x="20" y="180" width="210" height="80" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="125" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Shared template library</text>
<text x="125" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">versioned and tagged</text>
<text x="125" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">pinned by consumers</text>
<rect x="320" y="110" width="180" height="90" rx="6" fill="#e3ecf9" stroke="#35507a" />
<text x="410" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">CI orchestrator</text>
<text x="410" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">parses configuration</text>
<text x="410" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">builds the job graph</text>
<rect x="580" y="55" width="220" height="70" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="690" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Runners and agents</text>
<text x="690" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">x86, ARM, GPU sim, HIL benches</text>
<rect x="565" y="190" width="110" height="70" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="620" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Artifact registry</text>
<text x="620" y="236" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1b2a41">images, firmware</text>
<rect x="695" y="190" width="110" height="70" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="750" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Evidence store</text>
<text x="750" y="236" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1b2a41">reports, SBOM</text>
<line x1="230" y1="100" x2="318" y2="140" stroke="#35507a" stroke-width="1.5" marker-end="url(#pacArrow)" />
<line x1="230" y1="220" x2="318" y2="172" stroke="#35507a" stroke-width="1.5" marker-end="url(#pacArrow)" />
<line x1="500" y1="140" x2="578" y2="100" stroke="#35507a" stroke-width="1.5" marker-end="url(#pacArrow)" />
<line x1="650" y1="125" x2="625" y2="188" stroke="#35507a" stroke-width="1.5" marker-end="url(#pacArrow)" />
<line x1="730" y1="125" x2="750" y2="188" stroke="#35507a" stroke-width="1.5" marker-end="url(#pacArrow)" />

<text x="410" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#555555`">Every change to the pipeline is a reviewed, versioned commit.</text>

</svg>

#### Platform Comparison

| Platform | Definition format | Reuse mechanisms | Notable features |
| --- | --- | --- | --- |
| GitHub Actions | YAML in `.github/workflows` | Reusable workflows (`workflow_call`), composite actions, marketplace actions | Matrix, concurrency groups, environments with protection rules, OIDC identity tokens |
| GitLab CI/CD | `.gitlab-ci.yml` | `include`, `extends`, CI/CD components, parent-child and multi-project pipelines | `needs` DAG, `rules`, `resource_group`, dynamic child pipelines, `interruptible` |
| Jenkins | `Jenkinsfile` (Groovy, declarative or scripted) | Shared libraries | Agent labels, large plugin ecosystem, lockable resources plugin |
| Azure Pipelines | YAML | Templates | Stages, jobs, deployment jobs, environments, `dependsOn` |
| Buildkite | YAML, with dynamic upload | Plugins, generated pipelines | Self-hosted agents, runtime pipeline upload |
| CircleCI | YAML | Orbs | Workflows, reusable config |
| Tekton | Kubernetes custom resources | Task and pipeline catalogs | Cloud-native, runs on Kubernetes |
| Dagger | General-purpose language SDKs (for example Go, Python, TypeScript) | Ordinary code modules | Containerized steps that run identically locally and in CI |

Feature names, limits, and availability change between releases and plans, so verify against current platform documentation before depending on any specific capability.

#### Declarative versus Scripted Definitions

| Aspect | Declarative (YAML, declarative Jenkinsfile) | Scripted or code-based (Groovy, SDKs) |
| --- | --- | --- |
| Readability | High for standard flows | Depends on code quality |
| Validation | Schema linting is possible before running | Errors often appear at run time |
| Flexibility | Limited by the platform's keywords | Arbitrary logic, loops, conditionals |
| Reviewability | Easy to see structure in a diff | Behavior can be hidden in helper code |
| Security surface | Smaller | Larger; arbitrary code in the control plane |
| Best for | Most pipelines | Complex generation logic; keep it in separate, tested programs |

A practical rule is to keep the orchestration declarative and push complex logic into scripts or generators that have their own unit tests.

#### YAML Pitfalls

- **Implicit typing.** An unquoted `python-version: 3.10` is read as the number 3.1. Quote version strings.
- **Indentation errors.** A wrong indent can silently change structure without an error, so lint every definition.
- **Boolean-like keys and values.** Some YAML 1.1 parsers read `on`, `yes`, or `no` as booleans. Platforms and tools differ, which can matter for policy tools.
- **Anchors and merge keys.** Support varies by platform and version. Prefer the platform's native reuse features.
- **Shell semantics.** Multi-line `run` or `script` blocks follow the runner's default shell rules (for example `bash -e` versus `sh`). Use `set -euo pipefail` in scripts to avoid ignoring failures.
- **Expression injection.** Interpolating untrusted data into shell commands is dangerous (see the security section).

### Thin Definitions, Thick Scripts

Keep orchestration in the pipeline file and behavior in versioned scripts. This lets developers reproduce any CI step locally and keeps the YAML small.

**Example**

```bash
#!/usr/bin/env bash
# tools/ci/build.sh - identical entry point for laptops and CI runners
set -euo pipefail

ROS_DISTRO="${ROS_DISTRO:-jazzy}"
BUILD_TYPE="${BUILD_TYPE:-RelWithDebInfo}"

# shellcheck disable=SC1090
source "/opt/ros/${ROS_DISTRO}/setup.bash"

colcon build \
  --event-handlers console_cohesion+ \
  --cmake-args \
    -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
    -DCMAKE_CXX_COMPILER_LAUNCHER=ccache
```

```bash
#!/usr/bin/env bash
# tools/ci/test.sh
set -euo pipefail

ROS_DISTRO="${ROS_DISTRO:-jazzy}"
source "/opt/ros/${ROS_DISTRO}/setup.bash"
source install/setup.bash

colcon test --return-code-on-test-failure
colcon test-result --verbose
```

Thresholds and policy values (coverage minimums, scenario pass criteria, timeout limits) should live in a version-controlled file that scripts read, rather than being buried in YAML. A change to a threshold then appears as a clear, reviewable diff and can require owner approval.

### Example: GitHub Actions Pull Request Pipeline

This workflow demonstrates a lint gate, an architecture matrix, caching, evidence upload, concurrency control, and an aggregate gate job. Version tags such as `@v4` appear for readability, but production pipelines should pin third-party actions to full commit SHAs because tags are mutable. Runner labels, container images, and available features vary by plan and over time, so verify them before use.

**Example**

```yaml
name: pr-pipeline

on:
  pull_request:
    branches: [main]
  workflow_dispatch:

concurrency:
  group: pr-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: true

permissions:
  contents: read

env:
  ROS_DISTRO: jazzy

jobs:
  lint:
    runs-on: ubuntu-24.04
    timeout-minutes: 10
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install pre-commit
      - run: pre-commit run --all-files --show-diff-on-failure

  build-test:
    needs: lint
    timeout-minutes: 45
    strategy:
      fail-fast: false
      matrix:
        include:
          - arch: amd64
            runner: ubuntu-24.04
          - arch: arm64
            runner: ubuntu-24.04-arm
    runs-on: ${{ matrix.runner }}
    container: ros:jazzy-ros-base
    steps:
      - uses: actions/checkout@v4
        with:
          path: src/nav_stack

      - uses: actions/cache@v4
        with:
          path: ~/.ccache
          key: ccache-${{ matrix.arch }}-${{ github.sha }}
          restore-keys: |
            ccache-${{ matrix.arch }}-

      - name: Install dependencies
        run: |
          apt-get update
          apt-get install -y --no-install-recommends ccache
          rosdep update --rosdistro "$ROS_DISTRO"
          rosdep install --from-paths src --ignore-src -y --rosdistro "$ROS_DISTRO"

      - name: Build
        run: bash src/nav_stack/tools/ci/build.sh

      - name: Test
        run: bash src/nav_stack/tools/ci/test.sh

      - name: Upload test evidence
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-results-${{ matrix.arch }}-${{ github.sha }}
          path: build/**/test_results/
          retention-days: 30

  pr-gate:
    if: always()
    needs: [lint, build-test]
    runs-on: ubuntu-24.04
    timeout-minutes: 5
    steps:
      - name: Fail unless every required job succeeded
        if: contains(needs.*.result, 'failure') || contains(needs.*.result, 'cancelled') || contains(needs.*.result, 'skipped')
        run: exit 1
```

Design notes:

- The `concurrency` group cancels superseded runs on the same pull request, saving runner capacity.
- Top-level `permissions: contents: read` limits the default token to the minimum.
- `fail-fast: false` lets both architectures report, so a failure on one does not hide the status of the other.
- The `container` key cannot reference the `env` context, so the distribution name is written literally there.
- `pr-gate` is the only job that needs to be configured as a required status check. Adding or renaming jobs then does not require changing branch protection rules.
- Treating a skipped job as a failure in the gate prevents a silently skipped check from counting as success. Relax this deliberately if a job is intentionally conditional.
- Native ARM runners and the cache key strategy depend on platform availability and plan. Verify both.

### Example: Reusable Workflow

Shared logic belongs in one place. A reusable workflow exposes inputs and is called by many repositories. Reusable workflows are limited by caller permissions and by platform limits on nesting and call counts, so check current documentation.

**Example**

```yaml
# .github/workflows/ros-build-test.yml  (in the shared repository my-org/robotics-ci)
name: ros-build-test

on:
  workflow_call:
    inputs:
      ros_distro:
        type: string
        required: true
      runner:
        type: string
        default: ubuntu-24.04
      timeout_minutes:
        type: number
        default: 45

permissions:
  contents: read

jobs:
  build-test:
    runs-on: ${{ inputs.runner }}
    timeout-minutes: ${{ inputs.timeout_minutes }}
    container: ros:${{ inputs.ros_distro }}-ros-base
    steps:
      - uses: actions/checkout@v4
        with:
          path: src/app
      - name: Build and test
        env:
          ROS_DISTRO: ${{ inputs.ros_distro }}
        run: |
          apt-get update
          rosdep update --rosdistro "$ROS_DISTRO"
          rosdep install --from-paths src --ignore-src -y --rosdistro "$ROS_DISTRO"
          . "/opt/ros/$ROS_DISTRO/setup.sh"
          colcon build
          colcon test --return-code-on-test-failure
```

```yaml
# .github/workflows/nightly.yml  (in a consuming repository)
name: nightly

on:
  schedule:
    - cron: "0 2 * * *"

jobs:
  jazzy-amd64:
    permissions:
      contents: read
    uses: my-org/robotics-ci/.github/workflows/ros-build-test.yml@v2
    with:
      ros_distro: jazzy

  jazzy-arm64:
    permissions:
      contents: read
    uses: my-org/robotics-ci/.github/workflows/ros-build-test.yml@v2
    with:
      ros_distro: jazzy
      runner: ubuntu-24.04-arm
```

Consumers should reference the shared workflow by an immutable version (a release tag controlled by a trusted team, or better, a commit SHA). A floating reference such as `@main` lets a single upstream edit change every consumer's pipeline without review.

### Example: GitLab CI/CD Pipeline with DAG, Matrix-Style Jobs, and a HIL Lock

This pipeline demonstrates `rules`, `needs`, templates via `extends`, a pinned include, a resource group that serializes bench access, and `interruptible` settings that protect release jobs from automatic cancellation.

**Example**

```yaml
stages: [lint, build, test, package, hil, release]

workflow:
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG

default:
  image: registry.example.com/ci/ros-jazzy-builder@sha256:<digest>
  interruptible: true
  timeout: 45m

variables:
  ROS_DISTRO: jazzy
  CCACHE_DIR: "$CI_PROJECT_DIR/.ccache"

include:
  - project: robotics/ci-templates
    ref: v2.3.0                  # immutable tag controlled by the platform team
    file: /templates/sbom.yml    # defines the hidden job .sbom

.ros-job:
  cache:
    key: "ccache-$CI_JOB_NAME"
    paths: [.ccache/]

lint:
  stage: lint
  script:
    - pre-commit run --all-files

.build:
  extends: .ros-job
  stage: build
  script:
    - bash tools/ci/build.sh
  artifacts:
    paths: [build/, install/]
    expire_in: 1 week

build:amd64:
  extends: .build
  tags: [amd64]

build:arm64:
  extends: .build
  tags: [arm64]

.test:
  extends: .ros-job
  stage: test
  script:
    - bash tools/ci/test.sh
  artifacts:
    when: always
    reports:
      junit: build/**/test_results/**/*.xml
    expire_in: 1 month

test:amd64:
  extends: .test
  tags: [amd64]
  needs: ["build:amd64"]

test:arm64:
  extends: .test
  tags: [arm64]
  needs: ["build:arm64"]

sim:regression:
  extends: .ros-job
  stage: test
  tags: [amd64, gpu]
  needs: ["build:amd64"]
  script:
    - bash tools/ci/run_sim.sh --seed 1234 --report reports/sim.json
  artifacts:
    when: always
    paths: [reports/]
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
      changes: ["src/**/*", "sim/**/*"]
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG

package:
  stage: package
  interruptible: false
  needs: ["test:amd64", "test:arm64", "sim:regression"]
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG
  script:
    - bash tools/ci/package_sign.sh
  artifacts:
    paths: [dist/]
    expire_in: 1 year

sbom:
  extends: .sbom                 # hidden job from the included template
  stage: package
  needs: ["package"]

hil:smoke:
  stage: hil
  interruptible: false
  needs: ["package"]
  tags: [hil-bench-a]
  resource_group: hil-bench-a    # one job at a time may use this bench
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG
  script:
    - bash tools/ci/flash.sh dist/firmware.bin
    - bash tools/ci/run_hil.sh --report reports/hil.xml
  after_script:
    - bash tools/ci/bench_safe_state.sh
  artifacts:
    when: always
    reports:
      junit: reports/hil.xml

release:staging:
  stage: release
  interruptible: false
  needs: ["hil:smoke"]
  rules:
    - if: $CI_COMMIT_TAG
  environment:
    name: staging
  script:
    - bash tools/ci/rollout.sh --ring staging --release "$CI_COMMIT_TAG"

release:production:
  stage: release
  interruptible: false
  needs: ["release:staging"]
  rules:
    - if: $CI_COMMIT_TAG
      when: manual
  environment:
    name: production
  script:
    - bash tools/ci/rollout.sh --ring production-staged --release "$CI_COMMIT_TAG"
```

Design notes:

- `needs` turns the stage list into a DAG, so `test:amd64` starts as soon as `build:amd64` finishes, without waiting for the ARM build.
- `rules` with `changes` skips the simulation on merge requests that touch neither source nor simulation files. A job listed in `needs` that may not exist in a given pipeline causes a configuration error unless the dependency is marked optional. Here `package` runs only where `sim:regression` always runs, so the dependency is safe.
- `interruptible: true` by default lets a new push cancel a redundant run. Jobs that package, touch hardware, or deploy are marked `interruptible: false` so cancellation cannot interrupt them midway.
- `resource_group` serializes access to the bench, and `after_script` runs the safe-state routine even after a failure.
- `when: manual` on the production job is the Continuous Delivery decision point. Removing it would make the pipeline deploy automatically.
- Include a shared template only at an immutable `ref`.

### Example: Jenkins Declarative Pipeline and Shared Library

**Example**

```groovy
pipeline {
    agent none

    options {
        timestamps()
        timeout(time: 90, unit: 'MINUTES')
        disableConcurrentBuilds abortPrevious: true
        buildDiscarder(logRotator(numToKeepStr: '50'))
    }

    environment {
        ROS_DISTRO = 'jazzy'
    }

    stages {
        stage('Static analysis') {
            agent { label 'linux && amd64' }
            steps {
                sh 'pre-commit run --all-files'
            }
        }

        stage('Build and test') {
            parallel {
                stage('amd64') {
                    agent { label 'linux && amd64' }
                    steps {
                        sh 'bash tools/ci/build.sh && bash tools/ci/test.sh'
                    }
                    post {
                        always {
                            junit allowEmptyResults: true,
                                  testResults: 'build/**/test_results/**/*.xml'
                        }
                    }
                }
                stage('arm64') {
                    agent { label 'linux && arm64' }
                    steps {
                        sh 'bash tools/ci/build.sh && bash tools/ci/test.sh'
                    }
                    post {
                        always {
                            junit allowEmptyResults: true,
                                  testResults: 'build/**/test_results/**/*.xml'
                        }
                    }
                }
            }
        }

        stage('HIL smoke') {
            when { branch 'main' }
            agent { label 'hil-bench-a' }
            options { lock(resource: 'hil-bench-a') }
            steps {
                sh 'bash tools/ci/run_hil.sh --report reports/hil.xml'
            }
            post {
                always {
                    sh 'bash tools/ci/bench_safe_state.sh'
                    junit allowEmptyResults: true, testResults: 'reports/hil.xml'
                }
            }
        }
    }
}
```

Notes:

- Declarative pipelines perform an implicit source checkout on each agent unless `skipDefaultCheckout` is set.
- `when { branch ... }` applies to multibranch pipeline jobs.
- `lock` comes from the Lockable Resources plugin, and the `abortPrevious` option of `disableConcurrentBuilds` depends on the Jenkins version. Verify both on your installation.

A **shared library** lets many repositories reuse one pipeline definition. The library is loaded by a pinned version.

```groovy
// Jenkinsfile in a consuming repository
@Library('robotics-pipeline@v2.1.0') _

rosPipeline(distro: 'jazzy', archs: ['amd64', 'arm64'])
```

```groovy
// vars/rosPipeline.groovy in the shared library repository
def call(Map cfg = [:]) {
    String distro = cfg.get('distro', 'jazzy')
    List<String> archs = cfg.get('archs', ['amd64', 'arm64'])

    pipeline {
        agent none
        stages {
            stage('Build and test') {
                steps {
                    script {
                        Map branches = [:]
                        archs.each { arch ->
                            branches[arch] = {
                                node("linux && ${arch}") {
                                    checkout scm
                                    withEnv(["ROS_DISTRO=${distro}"]) {
                                        sh 'bash tools/ci/build.sh && bash tools/ci/test.sh'
                                    }
                                }
                            }
                        }
                        parallel branches
                    }
                }
            }
        }
    }
}
```

Pipeline Groovy executes in a restricted interpreter that has serialization constraints and limited support for some language features, so keep heavy logic in scripts called from `sh` steps.

### Example: Dynamic Child Pipeline for Changed Packages

In a monorepo with many packages, running everything on every change wastes time. A generator job reads the package dependency graph and the changed paths, then emits a child pipeline for only the affected packages and their dependents.

**Example**

```python
#!/usr/bin/env python3
"""gen_pipeline.py - emit a GitLab child pipeline for affected packages (illustrative)."""
from __future__ import annotations

import argparse
import json
import sys
from collections import defaultdict, deque
from pathlib import Path

BUILDER_IMAGE = "registry.example.com/ci/ros-jazzy-builder@sha256:<digest>"
GLOBAL_PREFIXES = ("pipeline/", "tools/", "docker/", ".gitlab-ci.yml")


def classify(paths: list[str], graph: dict[str, list[str]]) -> tuple[set[str], bool]:
    """Return (packages touched, whether a global file changed)."""
    packages: set[str] = set()
    global_change = False
    for path in paths:
        if path.startswith(GLOBAL_PREFIXES):
            global_change = True
            continue
        parts = path.split("/")
        if len(parts) > 2 and parts[0] == "src" and parts[1] in graph:
            packages.add(parts[1])
    return packages, global_change


def reverse_closure(graph: dict[str, list[str]], seeds: set[str]) -> set[str]:
    """Seeds plus every package that depends on them, directly or transitively."""
    dependents: dict[str, set[str]] = defaultdict(set)
    for pkg, deps in graph.items():
        for dep in deps:
            dependents[dep].add(pkg)
    seen = set(seeds)
    queue = deque(seeds)
    while queue:
        current = queue.popleft()
        for nxt in dependents.get(current, ()):
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
    return seen


def build_pipeline(affected: set[str]) -> dict:
    if not affected:
        # A child pipeline must contain at least one job.
        return {"noop": {"stage": "test", "script": ["echo 'No affected packages'"]}}

    packages = sorted(affected)
    pipeline: dict = {
        "stages": ["build", "test"],
        "build-affected": {
            "stage": "build",
            "image": BUILDER_IMAGE,
            "script": [
                ". /opt/ros/jazzy/setup.sh",
                "colcon build --packages-up-to " + " ".join(packages),
            ],
            "artifacts": {"paths": ["build/", "install/"], "expire_in": "1 day"},
        },
    }
    for pkg in packages:
        pipeline[f"test:{pkg}"] = {
            "stage": "test",
            "image": BUILDER_IMAGE,
            "needs": ["build-affected"],
            "script": [
                ". /opt/ros/jazzy/setup.sh",
                ". install/setup.sh",
                f"colcon test --packages-select {pkg} --return-code-on-test-failure",
            ],
        }
    return pipeline


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--graph", type=Path, required=True,
                        help="JSON object mapping package -> list of workspace dependencies")
    parser.add_argument("--changed", type=Path, required=True,
                        help="text file with one changed path per line")
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()

    graph = json.loads(args.graph.read_text(encoding="utf-8"))
    changed = [
        line.strip()
        for line in args.changed.read_text(encoding="utf-8").splitlines()
        if line.strip()
    ]

    touched, global_change = classify(changed, graph)
    affected = set(graph) if global_change else reverse_closure(graph, touched)

    args.out.parent.mkdir(parents=True, exist_ok=True)
    # JSON is a subset of YAML, so this file is also a valid CI configuration.
    args.out.write_text(json.dumps(build_pipeline(affected), indent=2), encoding="utf-8")

    print(f"touched={sorted(touched)} global_change={global_change}", file=sys.stderr)
    print(f"affected={sorted(affected)}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

Sample `ci/workspace.json`:

```json
{
  "nav_msgs_ext": [],
  "nav_core": ["nav_msgs_ext"],
  "planner": ["nav_core"],
  "controller": ["nav_core"],
  "docking": ["controller", "nav_msgs_ext"]
}
```

Assume `changed.txt` contains the single line `src/nav_core/include/nav_core/costmap.hpp`.

**Output**



```
touched=['nav_core'] global_change=False
affected=['controller', 'docking', 'nav_core', 'planner']
```

The generated `generated.yml` begins as follows (abbreviated; the `test:docking`, `test:nav_core`, and `test:planner` jobs follow the same shape as `test:controller`):

```json
{
  "stages": [
    "build",
    "test"
  ],
  "build-affected": {
    "stage": "build",
    "image": "registry.example.com/ci/ros-jazzy-builder@sha256:<digest>",
    "script": [
      ". /opt/ros/jazzy/setup.sh",
      "colcon build --packages-up-to controller docking nav_core planner"
    ],
    "artifacts": {
      "paths": [
        "build/",
        "install/"
      ],
      "expire_in": "1 day"
    }
  },
  "test:controller": {
    "stage": "test",
    "image": "registry.example.com/ci/ros-jazzy-builder@sha256:<digest>",
    "needs": [
      "build-affected"
    ],
    "script": [
      ". /opt/ros/jazzy/setup.sh",
      ". install/setup.sh",
      "colcon test --packages-select controller --return-code-on-test-failure"
    ]
  }
}
```

The package `nav_msgs_ext` is not retested because it is a dependency of the changed package, not a dependent. The parent pipeline generates and then runs the child:

```yaml
generate-child:
  stage: build
  script:
    - git diff --name-only "$CI_MERGE_REQUEST_DIFF_BASE_SHA" HEAD > changed.txt
    - python3 tools/ci/gen_pipeline.py --graph ci/workspace.json --changed changed.txt --out generated.yml
  artifacts:
    paths: [generated.yml]

run-child:
  stage: test
  needs: ["generate-child"]
  trigger:
    include:
      - artifact: generated.yml
        job: generate-child
    strategy: depend
```

Cautions:

- The diff command needs enough Git history to resolve the base commit. Configure clone depth accordingly.
- `strategy: depend` makes the parent pipeline succeed or fail with the child. Without it, a failing child would not fail the parent.
- Whenever a rule is uncertain (for example, a change outside `src/`), the generator must fail safe by selecting everything rather than nothing.
- Generated pipelines are harder to debug, so always archive the generated definition as an artifact.

### Reuse, Versioning, and Governance

Shared pipeline code is infrastructure. A defect in a shared template can break every consumer, and a malicious change can compromise every consumer.

| Practice | Rationale |
| --- | --- |
| Semantic versioning for templates | Consumers can distinguish breaking changes (major) from additive features (minor) and fixes (patch) |
| Consumers pin to immutable references | Prevents unreviewed upstream changes from altering builds |
| Canary adoption of new template versions | Roll a new template version out to a pilot repository first, then widen |
| Changelog and deprecation policy | Gives consumers time to migrate |
| Code ownership of pipeline files | Sensitive files require review by designated owners |
| Separate privileges for release logic | Jobs that sign or deploy live in protected configuration that ordinary contributors cannot edit |
| Organization-level enforcement | Rulesets or policies can require specific workflows or checks. Availability depends on platform and plan |
| Record the pipeline version in release evidence | Allows exact reproduction of how a release was built |

**Example**

Ownership rules in GitHub `CODEOWNERS` syntax (other platforms use different syntax):



```
# Pipeline definitions and CI scripts require release-engineering review
/.github/workflows/    @my-org/release-engineering
/tools/ci/             @my-org/release-engineering
# Gate thresholds require both safety and release-engineering approval
/ci/thresholds.yaml    @my-org/safety-team @my-org/release-engineering
```

A release manifest fragment that records pipeline provenance:

```yaml
provenance:
  source_sha: 9f3c2ab0000000000000000000000000000000
  pipeline_definition_sha: 41be77c0000000000000000000000000000000
  shared_template: robotics-ci@v2.3.0
  builder_image: registry.example.com/ci/ros-jazzy-builder@sha256:<digest>
  pipeline_run: 48213
```

Because the pipeline definition lives in the repository, a release branch built two years ago still contains the definition that built it. If that definition includes shared templates, pinning them keeps the rebuild possible.

### Secrets, Permissions, and Pipeline Security

The pipeline holds powerful credentials and executes code from many authors, which makes it a high-value target.

| Control | Practice |
| --- | --- |
| Least-privilege tokens | Declare minimal permissions per workflow and per job |
| Short-lived credentials | Prefer federated identity (OIDC) over long-lived static secrets where the platform supports it |
| Protected environments | Production secrets are available only to jobs on protected branches or tags, behind approval rules |
| Pinned dependencies | Pin actions, includes, base images, and tool versions to commit SHAs or digests |
| Ephemeral runners | Fresh runner per job for untrusted code, so state cannot persist between runs |
| Runner separation | Runners attached to hardware or secrets must never execute code from forks or unreviewed branches |
| Branch protection and review | Require independent review and status checks, restrict who can bypass, and audit bypass events |
| No secrets in logs or artifacts | Mask secrets, avoid echoing environment variables, and scan commits for leaked credentials |
| Signed artifacts and provenance | Sign images and firmware, record provenance, and verify signatures before deployment |
| Separate build and deploy credentials | A compromised build job cannot directly push to the fleet |

#### Expression Injection

Interpolating untrusted values (pull request titles, branch names, issue text) directly into shell commands lets an attacker inject commands. Pass such values through environment variables instead.

**Example**

Vulnerable pattern:

```yaml
- run: echo "Title: ${{ github.event.pull_request.title }}"
```

Safer pattern:

```yaml
- env:
    PR_TITLE: ${{ github.event.pull_request.title }}
  run: echo "Title: $PR_TITLE"
```

With the first form, a title containing shell metacharacters becomes part of the script text before the shell runs. With the second, the value reaches the shell only as data.

#### Triggers That Expose Secrets

Triggers that run in the context of the base repository (such as GitHub's `pull_request_target`) can expose secrets and write-capable tokens. Checking out and executing code from a fork's pull request within such a trigger is a well-known attack path. Use the unprivileged pull-request trigger for untrusted code, and keep privileged workflows free of execution of untrusted content. Other platforms have similar distinctions between forked and trusted pipelines, so consult their security guidance.

### Testing the Pipeline Itself

Pipeline code is software and deserves tests. A layered approach:

| Layer | What it catches | Example tools |
| --- | --- | --- |
| Syntax and schema validation | Malformed or invalid configuration | `yamllint`, `actionlint` for GitHub workflows, the GitLab CI lint API, the Jenkins declarative linter |
| Script static analysis | Shell bugs and unsafe constructs | `shellcheck`, language linters |
| Unit tests for generators and scripts | Wrong job selection, wrong flags | `pytest`, `bats` |
| Policy checks | Missing permissions, missing timeouts, unpinned references | Open Policy Agent with Conftest, custom scripts |
| Dry runs and local emulation | Obvious flow errors before pushing | Local runners such as `act` or `gitlab-ci-local` (fidelity is limited and varies) |
| Canary pipelines | Real-environment behavior of new templates | A pilot repository consuming the new template version |
| Negative tests | Gates that silently fail open | Deliberately failing inputs that must cause a red result |

**Example: Unit Tests for the Generator**

```python
# test_gen_pipeline.py
from gen_pipeline import build_pipeline, classify, reverse_closure

GRAPH = {
    "nav_msgs_ext": [],
    "nav_core": ["nav_msgs_ext"],
    "planner": ["nav_core"],
    "controller": ["nav_core"],
    "docking": ["controller", "nav_msgs_ext"],
}


def test_dependents_are_included():
    assert reverse_closure(GRAPH, {"nav_core"}) == {
        "nav_core", "planner", "controller", "docking"
    }


def test_leaf_change_affects_only_itself():
    assert reverse_closure(GRAPH, {"planner"}) == {"planner"}


def test_dependency_of_changed_package_is_not_retested():
    assert "nav_msgs_ext" not in reverse_closure(GRAPH, {"nav_core"})


def test_global_file_change_is_flagged():
    _, is_global = classify(["tools/ci/build.sh"], GRAPH)
    assert is_global


def test_unknown_paths_select_nothing_but_pipeline_stays_valid():
    touched, is_global = classify(["README.md"], GRAPH)
    assert not touched and not is_global
    assert "noop" in build_pipeline(set())
```

**Example: Pin-Check Script**

This script fails when any `uses:` reference in a workflow is not pinned to a full 40-character commit SHA.

```python
#!/usr/bin/env python3
"""check_pins.py - fail if workflow 'uses:' references are not pinned to a commit SHA."""
from __future__ import annotations

import re
import sys
from pathlib import Path

USES = re.compile(r"^\s*-?\s*uses:\s*(?P<ref>[^\s#]+)")
PINNED = re.compile(r"^[^@]+@[0-9a-f]{40}$")


def check(path: Path) -> list[str]:
    problems: list[str] = []
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
        match = USES.match(line)
        if not match:
            continue
        ref = match.group("ref").strip("'\"")
        if ref.startswith(("./", "docker://")):
            continue
        if not PINNED.match(ref):
            problems.append(f"{path}:{number}: unpinned reference {ref}")
    return problems


def main() -> int:
    problems: list[str] = []
    for path in sorted(Path(".github/workflows").glob("*.y*ml")):
        problems.extend(check(path))
    for problem in problems:
        print(problem)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
```

**Output**

Illustrative output for a workflow that uses version tags:



```
.github/workflows/pr.yml:14: unpinned reference actions/checkout@v4
.github/workflows/pr.yml:20: unpinned reference actions/cache@v4
```

The process exits with status 1, so a CI gate running this script blocks the change. Line-based matching is a simple heuristic and does not parse YAML structure, so it can miss unusual formatting.

**Example: Policy as Code with Conftest**

Open Policy Agent policies, evaluated by the Conftest tool, can enforce structural rules on parsed workflow files.

```rego
package workflows

import rego.v1

deny contains msg if {
    not input.permissions
    msg := "Workflow must declare top-level permissions"
}

deny contains msg if {
    some name, job in input.jobs
    not job.uses
    not job["timeout-minutes"]
    msg := sprintf("Job '%s' must set timeout-minutes", [name])
}
```

Run it with `conftest test --policy policy/ .github/workflows/pr.yml`.

**Output**



```
FAIL - .github/workflows/pr.yml - workflows - Workflow must declare top-level permissions
FAIL - .github/workflows/pr.yml - workflows - Job 'lint' must set timeout-minutes
```

Jobs that call a reusable workflow (`uses`) cannot set a timeout themselves, which is why the policy skips them. Output format and the `import rego.v1` syntax depend on the installed Conftest and OPA versions.

### Observability and Maintenance

A pipeline needs ongoing care. Track:

- **Duration:** median and 95th percentile per pipeline and per job, plus time on the critical path.
- **Queue time:** waiting for runners and benches, tracked separately from run time.
- **Success rate on mainline:** $\text{SR} = N_{\text{green}} / N_{\text{runs}}$.
- **Flaky rate:** tests that change outcome without a code change, plus the size of the quarantine backlog.
- **Time to repair a broken mainline:** the interval between a red mainline and the next green one.
- **Rerun rate:** reruns that turn red into green indicate flakiness or infrastructure problems.
- **Cost per run:** compute minutes weighted by runner type, especially GPU and bench time.

Maintenance practices:

- **Set timeouts everywhere.** A missing timeout can hold a scarce bench indefinitely.
- **Expire artifacts deliberately.** Short retention for intermediate artifacts, long retention for release evidence. Copy evidence required by regulation into controlled long-term storage, because CI platform retention limits may be shorter.
- **Automate dependency updates.** Use a bot to propose updates to pinned images, actions, and templates, and let the pipeline verify them.
- **Review and prune.** Periodically remove obsolete jobs, retire stale feature flags, and revisit tier assignments using the collected metrics.
- **Keep metrics diagnostic.** Metrics become targets, and targets get gamed. Use them to find bottlenecks, not to rank individuals.

### Common Anti-Patterns

| Anti-pattern | Why it harms | Remedy |
| --- | --- | --- |
| Pipeline configured in a web UI only | Not reviewable or reproducible | Define it in version-controlled code |
| One giant sequential job | Slow, opaque failures, no parallelism | Split by concern and build a DAG |
| Running every check on every commit | Slow feedback and wasted compute | Tier checks by trigger and use change-based selection |
| Rebuilding per environment | The tested binary differs from the deployed one | Build once, promote immutable artifacts |
| Logic embedded in YAML | Hard to test or run locally | Move logic into versioned scripts |
| Floating references (`@main`, `latest`) | Silent upstream changes alter builds | Pin to tags controlled by trusted owners, or better, to SHAs and digests |
| Unbounded jobs | Hung jobs block runners and benches | Timeouts on every job |
| Mutable shared benches without reset | Order-dependent, irreproducible results | Reset state before and after each job, serialize with locks |
| Untrusted code on hardware runners | A pull request could command real actuators | Isolate runners; run fork code only on ephemeral, unprivileged runners |
| Blind retries | Hides real intermittent defects | Retry only classified infrastructure failures |
| Ignoring flaky tests | Pipeline loses credibility | Quarantine with an owner and deadline, then fix |
| Many required checks tied to job names | Renaming jobs breaks branch protection | Use one aggregate gate job as the required check |
| Cache required for correctness | Cold cache changes results | Treat caches as optimization only |
| Secrets in repository or logs | Credential compromise | Secret manager, masking, scanning, short-lived credentials |
| Bypass path for urgent fixes | Unverified code reaches robots | A defined emergency path that still runs critical gates |
| Pipeline owned by one person | Bus factor and neglect | Shared ownership with code review |
| Interruptible release jobs | Cancellation mid-deploy leaves inconsistent state | Mark packaging, signing, and deployment jobs non-interruptible |

### Worked Scenario: Redesigning a Slow Navigation Pipeline

**Context.** A team maintains a ROS 2 monorepo with about 40 packages for autonomous mobile robots. A single linear pipeline takes roughly 70 minutes: build 15, all unit tests 10, simulation 30, packaging 5, HIL 10. Developers wait over an hour for feedback and bypass tests under pressure. The numbers below are illustrative.

**Step 1: Map the value stream.** Measurement shows that most pull requests change one or two packages, that simulation dominates run time, and that HIL benches queue during working hours.

**Step 2: Tier the checks.**

- *Pull request tier.* Lint, affected-package build with compiler caching, unit tests for affected packages and dependents, and a short simulation smoke set.
- *Mainline tier.* Full builds for amd64 and arm64, complete unit tests, full simulation regression, packaging, signing, SBOM generation, and HIL smoke tests.
- *Nightly tier.* Long simulation campaigns and soak tests.
- *Release tier.* Evidence bundle assembly, staging fleet deployment, manual approval, and ring rollout.

**Step 3: Build the graph.** On pull requests, a generator job computes affected packages from the dependency graph and emits a child pipeline. A single aggregate gate job becomes the only required status check.

**Step 4: Estimate the new latency.**

- *Pull request critical path:* lint (2) + affected build (6) + max(unit shards 5, simulation smoke 8) = 16 minutes.
- *Mainline critical path:* build (12) + simulation (30) + package (5) + HIL (10) = 57 minutes. The unit tests (8 minutes) run in parallel with simulation and sit off the critical path.

Pull-request feedback drops from about 70 to about 16 minutes. Mainline remains close to an hour but no longer blocks developers.

**Step 5: Protect scarce resources.** HIL jobs run only on mainline, use a resource lock per bench, and always call the safe-state script afterward. Four benches replace three to keep utilization around 0.75.

**Step 6: Add governance.** `CODEOWNERS` requires release-engineering review for pipeline files, shared templates are pinned to tags, third-party actions are pinned to commit SHAs, and a pin-check script runs in the pipeline.

**Step 7: Test the pipeline.** The generator has unit tests, workflow files are linted, and a policy check requires permissions and timeouts on every job. A pilot repository adopts each new template version before the wider rollout.

**Step 8: Measure and iterate.** The team tracks p95 duration, queue time for benches, flake rate, and rerun rate. They discover that two simulation scenarios cause most flaky failures, quarantine them with owners, and fix their sources of non-determinism over the next sprint.

### Practical Checklist

- The entire pipeline definition, scripts, and thresholds are in version control.
- Core build and test commands run identically locally and in CI.
- Checks are tiered by trigger, and each tier has a feedback-time target.
- The job graph is a DAG, and the critical path is known and monitored.
- Cheap, high-yield checks run first.
- One aggregate gate job serves as the required status check.
- Every job has a timeout, declared inputs and outputs, and bounded resources.
- Artifacts are built once, versioned, signed, and promoted unchanged.
- Builder images, third-party actions, and shared templates are pinned to immutable references.
- Scarce hardware is protected by runner labels, locks, and safe-state cleanup.
- Untrusted code never runs on runners attached to hardware or secrets.
- Permissions are least-privilege and credentials are short-lived.
- Release and deployment jobs are non-interruptible and protected by approvals where required.
- Shared templates are versioned, owned, and rolled out gradually.
- The pipeline's own definition, scripts, and policies are linted and tested.
- Pipeline version information is recorded in release provenance.
- Pipeline metrics are tracked and used diagnostically.

### Conclusion

Pipeline design is the discipline of arranging verification and delivery work so that feedback is fast, evidence is trustworthy, scarce resources are used well, and releases are repeatable. Pipeline as Code makes that arrangement explicit, reviewable, and reproducible, at the cost of making the pipeline itself a security-sensitive and maintainable software asset. For robotics and automation, effective pipelines tier checks from linting through simulation and HIL to staged fleet rollout, keep orchestration declarative with logic in tested scripts, protect hardware and credentials with isolation and least privilege, and record exactly how each release was built. Teams that treat the pipeline as a product, with owners, tests, versions, and metrics, tend to keep it fast and trustworthy as their systems grow.

**Related Topics**

- Quality Gates and Release Criteria
- Build Systems and Reproducible Builds (colcon, CMake, Bazel, Yocto)
- Test Sharding, Selection, and Flakiness Management
- Simulation-Based Test Orchestration and Scenario Management
- Hardware-in-the-Loop Infrastructure and Runner Scheduling
- Container Builder Images and Multi-Architecture Builds
- Artifact Management, Signing, and Promotion
- Release Evidence Bundles and Traceability Automation
- Over-the-Air Rollout Stages and Fleet Health Gating
- Pipeline Security, SLSA, and Software Supply Chain Controls
- Policy as Code (Open Policy Agent, Conftest) for CI Governance
- GitOps and Declarative Environment Management
- Pipeline Metrics and DORA Analysis