## CI Platforms (GitHub Actions, GitLab CI, Jenkins, Buildkite)


### Overview

A **CI platform** is the system that watches a source repository, decides which automation to run for each event, schedules that work onto machines, collects results, and reports status back to developers. Four widely used platforms are:

- **GitHub Actions:** CI/CD built into GitHub, configured with YAML workflows.
- **GitLab CI/CD:** CI/CD built into GitLab, configured with a `.gitlab-ci.yml` file and executed by GitLab Runner.
- **Jenkins:** a self-hosted, plugin-based automation server configured with `Jenkinsfile` pipelines (Groovy) and a controller/agent architecture.
- **Buildkite:** a hosted control plane (orchestration, UI, API) that dispatches jobs to agents running on infrastructure you operate.

Continuous Integration (CI) merges changes into a shared mainline frequently and verifies each one automatically. Continuous Delivery (CD) keeps every verified change releasable through an automated path. The platform is the machinery behind both, so its choice shapes cost, security posture, speed, and how well it handles robotics-specific needs.

Robotics and automation teams stress CI platforms in ways typical web teams do not:

- **Hardware-in-the-Loop (HIL) benches.** A HIL bench connects real controllers or sensors to a simulated environment. It is a scarce, stateful resource that needs exclusive access and safe-state cleanup.
- **Heterogeneous targets.** One repository may build x86-64 simulation containers, ARM64 edge-computer images, and microcontroller firmware.
- **GPU and heavy simulation.** Simulators need specialized runners that are expensive to leave idle.
- **Restricted lab networks.** Benches often sit behind firewalls with no inbound connectivity.
- **Safety and compliance evidence.** The platform must retain tamper-resistant test reports, signed artifacts, and traceability exports.
- **Long-lived fielded releases.** A release built years ago may need to be rebuilt or patched.
- **Physical consequences.** A runner attached to hardware that executes untrusted code can command real actuators.

**Key Points**

- All four platforms share one conceptual model: an event triggers a pipeline definition, the control plane builds a job graph, and runners or agents execute jobs. Differences lie in *who operates each plane*, *how reuse and governance work*, and *how much comes built in*.
- The decision is rarely "which is best" and usually "which fits our source host, our hardware, our security model, and our operations capacity".
- Keeping real logic in versioned scripts that run identically on a laptop and on any platform makes the platform choice reversible.
- Hardware-attached execution (HIL, test robots) is where platforms differ most, and it should drive requirements gathering.
- Feature names, limits, tiers, and pricing change often. Treat the specifics in this material as a map and verify against current vendor documentation before committing.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Control plane | The component that receives events, stores pipeline state, schedules jobs, and presents UI and APIs |
| Execution plane | The machines, containers, or pods that actually run job steps |
| Runner / agent | The process on an execution host that fetches and runs jobs (GitHub and GitLab say "runner"; Jenkins and Buildkite say "agent") |
| Controller | Jenkins' name for its central server (formerly "master") |
| Executor | In GitLab Runner, the mechanism used to run a job (shell, Docker, Kubernetes, autoscaling variants). In Jenkins, a slot on a node that runs one build |
| Pipeline | The automated workflow triggered by an event, composed of jobs |
| Job | A unit of work executed on one runner or agent |
| Step | One command or action inside a job |
| Trigger | An event that starts a pipeline: push, pull request, tag, schedule, manual dispatch, webhook, or upstream completion |
| Label / tag / queue | The selector that routes a job to a class of runners or agents |
| Matrix | A construct expanding one job definition over parameter combinations such as CPU architecture |
| Artifact | An output file or set of files retained from a job |
| Cache | Reusable intermediate data that speeds up runs but must never be required for correctness |
| Ephemeral runner | A runner created for one job and destroyed afterward, so state cannot leak between jobs |
| Self-hosted | Execution infrastructure operated by the user rather than by the platform vendor |
| OIDC (OpenID Connect) | A protocol where the CI platform issues a short-lived signed identity token that a cloud provider or secret manager can verify, replacing stored long-lived credentials |
| Resource lock | A mutual-exclusion mechanism ensuring only one job at a time uses a scarce resource such as a HIL bench |
| HIL / SIL | Hardware-in-the-Loop: real hardware attached to a simulated environment. Software-in-the-Loop: production software against a fully simulated plant |
| Merge queue (merge train) | A mechanism that validates each change against the current mainline plus queued changes before merging |
| Pipeline as Code | Defining the pipeline in version-controlled text files |
| JCasC | Jenkins Configuration as Code: a plugin that defines Jenkins controller configuration in YAML |
| SBOM | Software Bill of Materials: a machine-readable inventory of components in a build artifact |
| Provenance | Verifiable metadata describing how, where, and from what inputs an artifact was built |

### What a CI Platform Provides

| Capability | Purpose |
| --- | --- |
| Event intake | Receive webhooks or poll the repository for changes |
| Pipeline definition and parsing | Read the pipeline file, validate it, and expand it into a job graph |
| Scheduling | Match jobs to runners by label, tag, or queue, honoring concurrency limits |
| Execution isolation | Run each job in a clean workspace, container, VM, or pod |
| Credential management | Inject secrets and identity tokens into jobs with scoped access |
| Artifact and report handling | Store binaries, logs, JUnit reports, and evidence |
| Status reporting | Update commit statuses and pull-request checks; notify authors |
| Governance | Protected branches, required checks, approvals, audit logs, and policy enforcement |
| Extensibility | Reusable templates, plugins, marketplace actions, APIs |
| Observability | Run durations, queue times, success rates, logs, and metrics |

### Architecture: Control Plane and Execution Plane

All four platforms separate *deciding what runs* from *running it*. The platforms differ in who owns each plane.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 340" width="880" height="340" role="img" aria-labelledby="cpTitle">
<title id="cpTitle">CI Platform Control Plane and Execution Plane (svg_diagram)</title>
<text x="440" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#35507a">CI Platform Control Plane and Execution Plane (svg_diagram)</text>
<rect x="20" y="48" width="195" height="32" rx="6" fill="#35507a" />
<text x="117" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#ffffff">GitHub Actions</text>
<rect x="235" y="48" width="195" height="32" rx="6" fill="#35507a" />
<text x="332" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#ffffff">GitLab CI/CD</text>
<rect x="450" y="48" width="195" height="32" rx="6" fill="#35507a" />
<text x="547" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Jenkins</text>
<rect x="665" y="48" width="195" height="32" rx="6" fill="#35507a" />
<text x="762" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Buildkite</text>
<rect x="20" y="100" width="195" height="80" rx="6" fill="#e3ecf9" stroke="#35507a" />
<text x="117" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Control plane</text>
<text x="117" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">GitHub.com or</text>
<text x="117" y="159" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">GitHub Enterprise Server</text>
<rect x="235" y="100" width="195" height="80" rx="6" fill="#e3ecf9" stroke="#35507a" />
<text x="332" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Control plane</text>
<text x="332" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">GitLab.com, Self-Managed,</text>
<text x="332" y="159" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">or Dedicated</text>
<rect x="450" y="100" width="195" height="80" rx="6" fill="#e3ecf9" stroke="#35507a" />
<text x="547" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Control plane</text>
<text x="547" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Self-managed controller</text>
<text x="547" y="159" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">(plugins, JENKINS_HOME)</text>
<rect x="665" y="100" width="195" height="80" rx="6" fill="#e3ecf9" stroke="#35507a" />
<text x="762" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Control plane</text>
<text x="762" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Buildkite SaaS: UI, API,</text>
<text x="762" y="159" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">orchestration, job queue</text>
<rect x="20" y="226" width="195" height="86" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="117" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Execution plane</text>
<text x="117" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">GitHub-hosted runners,</text>
<text x="117" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">self-hosted runners,</text>
<text x="117" y="301" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Kubernetes (ARC)</text>
<rect x="235" y="226" width="195" height="86" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="332" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Execution plane</text>
<text x="332" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">GitLab Runner executors:</text>
<text x="332" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">shell, docker, kubernetes,</text>
<text x="332" y="301" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">autoscaling</text>
<rect x="450" y="226" width="195" height="86" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="547" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Execution plane</text>
<text x="547" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Agents: inbound, SSH,</text>
<text x="547" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">or ephemeral Kubernetes</text>
<text x="547" y="301" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">pods</text>
<rect x="665" y="226" width="195" height="86" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="762" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1b2a41">Execution plane</text>
<text x="762" y="269" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Agents you operate, grouped</text>
<text x="762" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">in queues or clusters;</text>
<text x="762" y="301" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">hosted agents optional</text>
<line x1="117" y1="224" x2="117" y2="182" stroke="#35507a" stroke-width="1.5" marker-end="url(#cpArrow)" />
<line x1="332" y1="224" x2="332" y2="182" stroke="#35507a" stroke-width="1.5" marker-end="url(#cpArrow)" />
<line x1="547" y1="224" x2="547" y2="182" stroke="#35507a" stroke-width="1.5" marker-end="url(#cpArrow)" />
<line x1="762" y1="224" x2="762" y2="182" stroke="#35507a" stroke-width="1.5" marker-end="url(#cpArrow)" />
<text x="125" y="208" font-family="sans-serif" font-size="10" fill="#35507a">polls for jobs</text>
<text x="340" y="208" font-family="sans-serif" font-size="10" fill="#35507a">polls for jobs</text>
<text x="555" y="208" font-family="sans-serif" font-size="10" fill="#35507a">connects in (or SSH out)</text>
<text x="770" y="208" font-family="sans-serif" font-size="10" fill="#35507a">polls for jobs</text>

<text x="440" y="334" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#555555`">Hosting options vary by edition and plan; verify against current vendor documentation.</text>

</svg>

#### Pull versus Push Dispatch

| Platform | Typical connection direction | Consequence for lab networks |
| --- | --- | --- |
| GitHub Actions self-hosted runner | Runner makes outbound HTTPS connections to GitHub | No inbound firewall rule needed; bench network only needs outbound access |
| GitLab Runner | Runner polls the GitLab server over HTTPS | Same: outbound only |
| Jenkins inbound agent | Agent connects to the controller (WebSocket or TCP) | Outbound only from the bench |
| Jenkins SSH agent | Controller connects to the agent over SSH | Requires the controller to reach the bench |
| Buildkite agent | Agent polls Buildkite's API over HTTPS | Outbound only |

The pull model is why HIL labs behind firewalls usually work well with all four platforms when configured appropriately.

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant SCM as Source host
    participant CP as CI control plane
    participant AG as Runner or agent
    participant ART as Artifact and evidence store
    Dev->>SCM: push or open pull request
    SCM->>CP: webhook event (same system on GitHub and GitLab)
    CP->>CP: read pipeline definition and build job graph
    AG->>CP: poll for work over outbound HTTPS
    CP-->>AG: assign job with short-lived job token
    AG->>SCM: fetch source at the commit
    AG->>AG: execute steps in clean workspace
    AG->>ART: upload artifacts and test reports
    AG->>CP: stream logs and report result
    CP->>SCM: update commit status and required checks
```

### Concept Mapping Across Platforms

The same ideas have different names and syntax on each platform. This table helps translate designs between them.

| Concept | GitHub Actions | GitLab CI/CD | Jenkins | Buildkite |
| --- | --- | --- | --- | --- |
| Definition file | `.github/workflows/*.yml` | `.gitlab-ci.yml` plus includes | `Jenkinsfile` (job creation via multibranch, folders, JCasC, or Job DSL) | `.buildkite/pipeline.yml`, often bootstrapped by a UI step that uploads it |
| Execution unit | Job containing steps | Job containing `script` lines | Stage with steps on an agent | Step becomes a job on an agent |
| Host selection | `runs-on` labels | `tags` | `agent { label ... }` | `agents: queue` |
| Dependency graph | `needs` | Stages, plus `needs` for DAG | Sequential stages, `parallel` blocks | `depends_on`, `wait` |
| Matrix | `strategy.matrix` | `parallel: matrix` | `matrix` directive | `matrix` attribute |
| Conditional execution | `if:` expressions | `rules:` | `when { }` | `if:` conditions |
| Manual approval | Environment required reviewers | `when: manual`, protected environments | `input` step | `block` step |
| Concurrency or lock | `concurrency` groups; one job per self-hosted runner | `resource_group` | Lockable Resources `lock` | `concurrency` with `concurrency_group` |
| Reuse | Reusable workflows, composite actions | `include`, `extends`, CI/CD components | Shared libraries | Plugins, generated pipelines |
| Secrets | Repository, organization, and environment secrets | CI/CD variables (masked, protected), external secret integration | Credentials plugin | Buildkite secrets, agent hooks plus external managers |
| OIDC identity | `permissions: id-token: write` | `id_tokens` | Plugin-dependent; verify | `buildkite-agent oidc request-token` |
| Artifacts | Upload and download actions | `artifacts:` | `archiveArtifacts`, `stash` | `artifact_paths`, `buildkite-agent artifact` |
| Caching | `actions/cache` | `cache:` | Agent-local disks, persistent volumes, plugins | Persistent agent disks, plugins, or hosted-agent features; verify |
| Test reports | Via actions and job summaries | `artifacts:reports:junit` | `junit` step | Annotations and test analytics products |
| Dynamic pipelines | Generated matrices via `fromJSON` | Dynamic child pipelines | Groovy logic, Job DSL | `buildkite-agent pipeline upload` (first-class) |
| Merge queue | `merge_group` event with GitHub merge queue | Merge trains | Via source host's queue | Via source host's queue |
| Source hosting | Yes (GitHub) | Yes (GitLab) | No | No |

### GitHub Actions

#### Model

A **workflow** is a YAML file in `.github/workflows/`. It declares **events** (`on:`) and **jobs**. Jobs run in parallel unless linked by `needs`. Each job names the runner it needs through `runs-on`, and consists of **steps** that run shell commands or invoke **actions** (reusable units from the Marketplace, other repositories, or the same repository).

Key features:

- **Runners.** GitHub-hosted runners (Linux, Windows, macOS, including Arm options and larger configurations on some plans), self-hosted runners, and Kubernetes-based scaling through Actions Runner Controller (ARC).
- **Events.** `push`, `pull_request`, `schedule`, `workflow_dispatch`, `workflow_call`, `release`, `merge_group`, and many more.
- **Reuse.** Reusable workflows (`workflow_call`) and composite actions.
- **Environments.** Named deployment targets with protection rules (required reviewers, wait timers, branch restrictions) and scoped secrets. Availability of some protection rules depends on repository visibility and plan.
- **OIDC.** Jobs with `id-token: write` can obtain a signed token and exchange it for short-lived cloud credentials.
- **Artifact attestations.** Signed build provenance for artifacts, generated with a dedicated action.
- **`GITHUB_TOKEN`.** An automatically issued, repository-scoped token whose permissions are set with the `permissions` key.
- **Merge queue.** Supported by GitHub through the `merge_group` event, which workflows must handle to report required checks.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Tight integration with pull requests, checks, code owners, and branch rules | Tied to GitHub as the source host |
| Large ecosystem of third-party actions | Third-party actions are third-party code running with job privileges; supply-chain risk requires pinning and review |
| Low setup effort for GitHub-hosted runs | Hardware scheduling is basic: runner labels plus `concurrency` groups |
| Fine-grained token permissions and OIDC | `concurrency` queues allow at most one running and one pending run per group, with newer pending runs replacing older pending ones (verify current behavior) |
| Scales self-hosted capacity on Kubernetes through ARC | Workflow files must live in one directory without subfolders; complex logic in YAML expressions becomes hard to maintain |
| Supports matrices, reusable workflows, and environments | Generating arbitrary child pipelines at run time is limited compared with GitLab or Buildkite |

#### Self-Hosted Runner Registration

For a HIL bench, a self-hosted runner attached to the bench receives only the jobs that request its labels.

**Example**

```bash
# On the bench computer, as an unprivileged service account
./config.sh \
  --url https://github.com/my-org \
  --token <short-lived-registration-token> \
  --name hil-bench-a \
  --labels hil-bench-a,linux \
  --runnergroup hil-benches \
  --ephemeral \
  --unattended

./run.sh
```

Notes:

- A self-hosted runner executes **one job at a time**, so a single runner per bench acts as a natural mutual-exclusion lock.
- `--ephemeral` makes the runner accept one job and then deregister. A supervisor (for example a systemd unit or a script) must re-register it with a fresh token for the next job. Just-in-time runner configuration through the REST API is an alternative.
- Restrict the runner group to trusted repositories and branches. Never expose a hardware-attached runner to workflows triggered by forks.
- Option names and token mechanics can change between runner releases; verify against current documentation.

#### Example Workflow: Build, Package, HIL, and Release

**Example**

```yaml
name: robot-ci

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]
  merge_group:

concurrency:
  group: ci-${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

permissions:
  contents: read

jobs:
  build-test:
    runs-on: ${{ matrix.runner }}
    timeout-minutes: 40
    strategy:
      fail-fast: false
      matrix:
        include:
          - { arch: amd64, runner: ubuntu-24.04 }
          - { arch: arm64, runner: ubuntu-24.04-arm }
    container:
      image: ghcr.io/my-org/ros-jazzy-builder@sha256:<multi-arch-index-digest>
    steps:
      - uses: actions/checkout@v4
      - name: Build
        run: bash tools/ci/build.sh
      - name: Test
        run: bash tools/ci/test.sh
      - name: Upload test evidence
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-results-${{ matrix.arch }}-${{ github.sha }}
          path: build/**/test_results/
          retention-days: 30

  package:
    if: github.event_name == 'push'
    needs: build-test
    runs-on: ubuntu-24.04
    timeout-minutes: 30
    permissions:
      contents: read
      id-token: write
      attestations: write
    steps:
      - uses: actions/checkout@v4
      - name: Build, sign, and write SBOM
        run: bash tools/ci/package_sign.sh
      - uses: actions/attest-build-provenance@v2
        with:
          subject-path: dist/*
      - uses: actions/upload-artifact@v4
        with:
          name: release-candidate-${{ github.sha }}
          path: dist/

  hil:
    if: github.event_name == 'push' && github.ref == 'refs/heads/main'
    needs: package
    runs-on: [self-hosted, linux, hil-bench-a]
    timeout-minutes: 60
    concurrency:
      group: hil-bench-a
      cancel-in-progress: false
    steps:
      - uses: actions/checkout@v4
      - uses: actions/download-artifact@v4
        with:
          name: release-candidate-${{ github.sha }}
          path: dist/
      - name: Flash and run HIL smoke suite
        run: bash tools/ci/flash_and_test.sh dist/firmware.bin
      - name: Return bench to safe state
        if: always()
        run: bash tools/ci/bench_safe_state.sh

  release:
    needs: hil
    runs-on: ubuntu-24.04
    environment: production   # configure required reviewers on this environment
    steps:
      - uses: actions/checkout@v4
      - run: bash tools/ci/rollout.sh --ring production-staged --release "$GITHUB_SHA"
```

Design notes:

- Version tags such as `@v4` appear for readability. Production workflows should pin third-party actions to full commit SHAs because tags are mutable.
- The HIL job runs only on pushes to `main`, so code from forks or unreviewed branches never reaches the bench-attached runner.
- A final step with `if: always()` returns the bench to a safe state after failures, but it cannot run if the runner process dies. Benches need their own watchdog and emergency-stop logic independent of the CI platform.
- The `production` environment is where the Continuous Delivery approval gate is configured. Removing the reviewers would make the pipeline deploy automatically.
- Runner labels (for example `ubuntu-24.04-arm`), image digests, and available protection rules vary by plan and over time; verify them.

### GitLab CI/CD

#### Model

GitLab combines source hosting, merge requests, a container registry, package registry, environments, and CI/CD in one product. The pipeline lives in `.gitlab-ci.yml`. **Stages** order groups of jobs, and `needs` converts the stage list into a directed acyclic graph so jobs start as soon as their dependencies finish. **GitLab Runner** executes jobs through a chosen **executor**.

Key features:

- **`rules`** for conditional jobs and workflow-level pipeline selection (`workflow:rules`).
- **`include`, `extends`, and CI/CD components** for reuse. Components are versioned units with typed `inputs`.
- **`parallel: matrix`** for parameter expansion.
- **Parent-child, multi-project, and dynamic child pipelines** for composition and generated pipelines.
- **`resource_group`** to serialize jobs that share a resource, with configurable processing order.
- **`interruptible`** jobs that may be auto-cancelled when a newer pipeline supersedes them.
- **Merge request pipelines, merged-results pipelines, and merge trains** (the merge queue equivalent).
- **Protected branches, protected variables, protected environments, and protected runners** for governance.
- **`id_tokens`** for OIDC identity tokens, and `secrets:` integration with external secret managers.
- **Built-in registries and environment tracking**, with some governance and security features dependent on the subscription tier.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Single application for source, review, registry, CI/CD, and environments | Tied to GitLab as the source host (mirroring can work but loses native integration) |
| Rich pipeline language: `needs`, `rules`, matrix, dynamic child pipelines | Large include chains can become hard to reason about |
| Strong runner model with several executors and autoscaling | Runner management (versions, tags, tokens, autoscaling) is your responsibility for self-managed capacity |
| `resource_group` is a first-class lock for shared hardware | Some governance, compliance, and security features depend on the plan |
| Self-managed option for air-gapped environments | Operating self-managed GitLab requires upgrade and capacity management |

#### Runner Configuration

**Example**

```toml
# /etc/gitlab-runner/config.toml (illustrative)
concurrent = 6
check_interval = 3

# Autoscaling-friendly container runner for general builds
[[runners]]
  name = "linux-amd64-docker"
  url = "https://gitlab.example.com"
  token = "<runner-authentication-token>"
  executor = "docker"
  [runners.docker]
    image = "registry.example.com/ci/ros-jazzy-builder@sha256:<digest>"
    privileged = false
    pull_policy = ["if-not-present"]
    volumes = ["/cache"]

# Shell runner attached to a HIL bench; one job at a time
[[runners]]
  name = "hil-bench-a"
  url = "https://gitlab.example.com"
  token = "<runner-authentication-token>"
  executor = "shell"
  limit = 1
```

Notes:

- Current GitLab versions create runners through the UI or API and issue a runner authentication token; the older registration-token workflow is deprecated. Check the version in use.
- `limit = 1` caps simultaneous jobs for that runner entry. `concurrent` caps total jobs across all runners on the host.
- Configure the bench runner as a **protected runner** (runs only on protected branches and tags) and restrict it to specific projects so merge requests from forks cannot reach hardware.
- Avoid `privileged = true` unless absolutely necessary; privileged containers weaken isolation.

#### Example Pipeline: Matrix, OIDC, HIL Lock, and Manual Release

**Example**

```yaml
stages: [test, package, hil, release]

workflow:
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG

default:
  image: registry.example.com/ci/ros-jazzy-builder@sha256:<digest>
  interruptible: true
  timeout: 45m
  retry:
    max: 2
    when: [runner_system_failure, stuck_or_timeout_failure]

build-test:
  stage: test
  tags: ["linux-$ARCH"]        # variable expansion in tags: verify support in your GitLab version
  parallel:
    matrix:
      - ARCH: [amd64, arm64]
  script:
    - bash tools/ci/build.sh
    - bash tools/ci/test.sh
  artifacts:
    when: always
    reports:
      junit: build/**/test_results/**/*.xml
    expire_in: 1 month

package:
  stage: package
  interruptible: false
  needs: ["build-test"]
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG
  id_tokens:
    SIGSTORE_ID_TOKEN:
      aud: sigstore
  script:
    - bash tools/ci/package_sign.sh
  artifacts:
    paths: [dist/]
    expire_in: 1 year

hil-smoke:
  stage: hil
  interruptible: false
  needs: ["package"]
  tags: [hil-bench-a]
  resource_group: hil-bench-a
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
    - if: $CI_COMMIT_TAG
  script:
    - bash tools/ci/flash_and_test.sh dist/firmware.bin
  after_script:
    - bash tools/ci/bench_safe_state.sh
  artifacts:
    when: always
    reports:
      junit: reports/hil.xml

release-production:
  stage: release
  interruptible: false
  needs: ["hil-smoke"]
  environment:
    name: production
  rules:
    - if: $CI_COMMIT_TAG
      when: manual
  script:
    - bash tools/ci/rollout.sh --ring production-staged --release "$CI_COMMIT_TAG"
```

Design notes:

- `workflow:rules` prevents duplicate branch and merge request pipelines by selecting which events create pipelines.
- `retry` is limited to runner and timeout failures so that real test failures are not silently rerun.
- Packaging, HIL, and release jobs are `interruptible: false` so a newer push cannot cancel them midway.
- `resource_group` serializes bench access, and `after_script` runs the safe-state routine even when the script fails.
- `when: manual` on the production job is the Continuous Delivery decision point. Environment-level approval rules, where available, add controlled sign-off.
- A hypothetical shared component could be included with `include: - component: $CI_SERVER_FQDN/robotics/ci-components/ros-build@2.1.0` plus `inputs:`. Always pin to a version tag controlled by a trusted team.

### Jenkins

#### Model

Jenkins is an open-source automation server written in Java. A **controller** stores configuration and job history, schedules builds, and serves the UI. **Agents** (nodes) provide executors that run the work. Pipelines are written in a `Jenkinsfile` in **declarative** syntax (structured, validated) or **scripted** syntax (Groovy programs). **Multibranch pipelines** and **organization folders** discover repositories and branches automatically and create jobs from each `Jenkinsfile`.

Key features:

- **Plugin ecosystem.** Source control integration, credentials, Kubernetes agents, lockable resources, test reporting, and notifications mostly arrive as plugins.
- **Shared libraries.** Versioned Groovy libraries loaded by name and ref (`@Library('name@v2.1.0')`).
- **Agent flexibility.** Permanent machines, SSH or inbound connections, and ephemeral Kubernetes pod agents.
- **Lockable Resources plugin.** Provides `lock(resource: ...)` for scarce hardware.
- **Credentials plugin.** Central credential store with `withCredentials` binding.
- **JCasC (Configuration as Code).** Declarative controller configuration for reproducible instances.
- **`input` step.** Pauses a pipeline for human approval, optionally restricted to named submitters.
- **Two release lines.** Weekly releases and Long-Term Support (LTS) releases; production controllers commonly follow LTS.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Maximum control and extensibility, including air-gapped deployment | You operate the controller: upgrades, plugin compatibility, backups, and security patching |
| Works with any source host | Plugin quality and maintenance vary, and plugin vulnerabilities are a recurring operational concern |
| Mature support for complex, long-running, hardware-attached builds | Groovy pipelines run in a restricted interpreter with serialization constraints; heavy logic belongs in scripts |
| Large installed base and community knowledge | Open-source Jenkins is typically run as a single active controller; scale by splitting into several controllers, and consult vendor documentation for commercial high-availability options |
| Free software license | Total cost includes infrastructure and staff time |

#### Operating Jenkins Reproducibly

The most common source of Jenkins pain is hand-configured controllers. Treat the controller as code:

1. Build the controller as a **container image** with a pinned Jenkins version.
2. Install plugins from a **pinned list** with `jenkins-plugin-cli`.
3. Configure the controller with **JCasC**.
4. Set **zero executors on the controller** so builds never run on the machine holding credentials and configuration.
5. Back up `JENKINS_HOME` (or its persistent volume) and rehearse restores.
6. Upgrade through a staging controller first.

**Example: Pinned Plugin List**

```text
# plugins.txt - versions are placeholders; pin real versions and review updates
workflow-aggregator:<version>
configuration-as-code:<version>
git:<version>
kubernetes:<version>
lockable-resources:<version>
credentials-binding:<version>
junit:<version>
```

**Example: JCasC Fragment**

```yaml
jenkins:
  systemMessage: "Managed by Configuration as Code - do not edit in the UI"
  numExecutors: 0
  nodes:
    - permanent:
        name: "hil-bench-a"
        remoteFS: "/home/jenkins"
        labelString: "hil-bench-a"
        numExecutors: 1
        mode: EXCLUSIVE
        launcher:
          inbound:
            workDirSettings:
              disabled: false
              internalDir: "remoting"
              failIfWorkDirIsMissing: false
```

The accepted JCasC schema depends on installed plugin versions. Verify field names against the reference page that the plugin generates inside your controller. `mode: EXCLUSIVE` makes the node accept only jobs that explicitly request its label.

#### Example Jenkinsfile: Matrix, Kubernetes Pod Agent, HIL Lock, and Approval

**Example**

```groovy
@Library('robotics-pipeline@v2.1.0') _   // pinned shared library (optional)

pipeline {
    agent none

    options {
        timestamps()
        timeout(time: 2, unit: 'HOURS')
        disableConcurrentBuilds abortPrevious: true
        buildDiscarder(logRotator(numToKeepStr: '30'))
    }

    stages {
        stage('Build and test') {
            matrix {
                axes {
                    axis { name 'ARCH'; values 'amd64', 'arm64' }
                }
                stages {
                    stage('Run') {
                        agent { label "linux && ${ARCH}" }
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
        }

        stage('Package') {
            when { branch 'main' }
            agent {
                kubernetes {
                    yaml '''
apiVersion: v1
kind: Pod
spec:
  nodeSelector:
    kubernetes.io/arch: amd64
  containers:
  - name: builder
    image: registry.example.com/ci/ros-jazzy-builder@sha256:<digest>
    command: ["sleep"]
    args: ["infinity"]
'''
                    defaultContainer 'builder'
                }
            }
            steps {
                sh 'bash tools/ci/package_sign.sh'
                archiveArtifacts artifacts: 'dist/**', fingerprint: true
                stash name: 'dist', includes: 'dist/**'
            }
        }

        stage('HIL smoke') {
            when { branch 'main' }
            agent { label 'hil-bench-a' }
            options { lock(resource: 'hil-bench-a') }
            steps {
                unstash 'dist'
                sh 'bash tools/ci/flash_and_test.sh dist/firmware.bin'
            }
            post {
                always {
                    sh 'bash tools/ci/bench_safe_state.sh'
                    junit allowEmptyResults: true, testResults: 'reports/hil.xml'
                }
            }
        }

        stage('Release approval') {
            when { branch 'main' }
            steps {
                timeout(time: 24, unit: 'HOURS') {
                    input message: 'Roll out to production fleet?',
                          submitter: 'release-managers'
                }
            }
        }

        stage('Rollout') {
            when { branch 'main' }
            agent { label 'linux && amd64' }
            steps {
                sh 'bash tools/ci/rollout.sh --ring production-staged'
            }
        }
    }
}
```

Design notes:

- `agent none` at the top prevents an implicit agent from being held while waiting for approval. The `input` step sits in a stage without an agent, so no executor is occupied during the wait.
- Declarative pipelines perform an implicit checkout on each agent unless `skipDefaultCheckout` is set.
- The `kubernetes` agent creates an ephemeral pod per build. The `nodeSelector` targets the architecture of the node. Pod specs, plugin versions, and the `abortPrevious` option depend on your installation.
- `when { branch ... }` applies to multibranch pipeline jobs.
- Credentials should be bound with `withCredentials([...])` only in the steps that need them, never exported to the whole pipeline environment.
- Jenkins Pipeline executes Groovy through a continuation-passing-style (CPS) interpreter on the controller. Keep heavy computation in scripts invoked by `sh` steps rather than in Groovy.

### Buildkite

#### Model

Buildkite splits the system cleanly: the **control plane** is hosted by the vendor (UI, API, scheduling, webhooks, notifications), and **agents** run on infrastructure you operate (or on vendor-provided hosted agents, an option to verify for your plan). A **pipeline** produces **builds**; a build consists of **steps**; each command step runs as a **job** on an agent selected by **queue**. Agents are grouped into queues, and in current Buildkite organizations, into **clusters** that isolate agents, tokens, and queues.

Key features:

- **Dynamic pipelines as a core feature.** A step runs `buildkite-agent pipeline upload` to add steps at run time, from a generator script that can inspect changed files or build parameters.
- **Step types.** `command`, `wait`, `block` (manual approval and inputs), `input`, `trigger` (another pipeline), `group`, and plugin-based steps.
- **Controls.** `depends_on`, `if` conditionals, `matrix`, `parallelism`, `retry` (automatic and manual), `soft_fail`, `timeout_in_minutes`, `priority`, `concurrency` with `concurrency_group`.
- **Hooks.** Shell scripts at lifecycle points (`environment`, `pre-checkout`, `post-checkout`, `pre-command`, `post-command`, `pre-exit`, and others) that can be defined at agent level (trusted) or in the repository.
- **Plugins.** Shared step behavior (for example Docker or Docker Compose wrappers) loaded by name and version.
- **Infrastructure templates.** Elastic CI Stack for AWS and a Kubernetes agent stack (agent-stack-k8s) for autoscaling agents.
- **Identity.** OIDC tokens through `buildkite-agent oidc request-token`, and a secrets feature plus hook-based integration with external secret managers.
- **No source hosting.** Buildkite connects to GitHub, GitLab, Bitbucket, and others through webhooks and commit statuses.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Hybrid model: vendor-run control plane, your own execution hosts (good for private networks, GPUs, and benches) | You provide and maintain all execution infrastructure and its images |
| First-class dynamic pipeline generation, suited to monorepos | Fewer built-in extras (source hosting, container registry); expect to assemble supporting services |
| Queue and concurrency-group model maps naturally to scarce hardware | Smaller marketplace than GitHub Actions; more of the glue is yours to write |
| Agent-level hooks give a trusted place for cleanup and credential logic | Repository-level hooks and plugins can run untrusted code if agents are not configured to restrict them |
| Scales to large agent fleets | Cost model and feature availability vary by plan; verify |

#### Example Pipeline: Queues, Concurrency Group, Dynamic Upload, and Block Step

**Example**

```yaml
# .buildkite/pipeline.yml
steps:
  - label: ":pipeline: Generate steps for changed packages"
    command: |
      git diff --name-only "origin/${BUILDKITE_PULL_REQUEST_BASE_BRANCH:-main}...HEAD" \
| python3 .buildkite/changed_packages.py \
| xargs python3 .buildkite/gen.py \
| buildkite-agent pipeline upload
    agents:
      queue: "linux-amd64"
    timeout_in_minutes: 5

  - wait

  - label: ":hammer: Build and test (amd64)"
    key: build-amd64
    command: bash tools/ci/build.sh && bash tools/ci/test.sh
    agents:
      queue: "linux-amd64"
    artifact_paths: "build/**/test_results/**/*"
    timeout_in_minutes: 40
    retry:
      automatic:
        - exit_status: -1       # agent lost; verify semantics in current docs
          limit: 2

  - label: ":hammer: Build and test (arm64)"
    key: build-arm64
    command: bash tools/ci/build.sh && bash tools/ci/test.sh
    agents:
      queue: "linux-arm64"
    artifact_paths: "build/**/test_results/**/*"
    timeout_in_minutes: 40

  - label: ":package: Package and sign"
    key: package
    if: build.branch == "main"
    depends_on: ["build-amd64", "build-arm64"]
    command: bash tools/ci/package_sign.sh
    agents:
      queue: "release"
    artifact_paths: "dist/**/*"

  - label: ":robot_face: HIL smoke"
    key: hil-smoke
    if: build.branch == "main"
    depends_on: "package"
    command: |
      buildkite-agent artifact download "dist/*" .
      bash tools/ci/flash_and_test.sh dist/firmware.bin
    concurrency: 1
    concurrency_group: "robotics/hil-bench-a"
    agents:
      queue: "hil-bench-a"
    artifact_paths: "reports/**/*"
    timeout_in_minutes: 60

  - block: ":rocket: Release to production fleet?"
    key: release-approval
    if: build.branch == "main"
    depends_on: "hil-smoke"

  - label: ":truck: Staged rollout"
    if: build.branch == "main"
    depends_on: "release-approval"
    command: bash tools/ci/rollout.sh --ring production-staged
    agents:
      queue: "release"
```

A minimal step generator, called with package names:

```python
#!/usr/bin/env python3
"""gen.py - emit Buildkite steps (as JSON) for the given package names."""
import json
import sys

steps = [
    {
        "label": f"test {pkg}",
        "key": f"test-{pkg}",
        "command": f"bash tools/ci/test_pkg.sh {pkg}",
        "agents": {"queue": "linux-amd64"},
        "timeout_in_minutes": 20,
    }
    for pkg in sys.argv[1:]
]
print(json.dumps({"steps": steps}, indent=2))
```

**Output**

For `python3 gen.py nav_core planner`:

```json
{
  "steps": [
    {
      "label": "test nav_core",
      "key": "test-nav_core",
      "command": "bash tools/ci/test_pkg.sh nav_core",
      "agents": {
        "queue": "linux-amd64"
      },
      "timeout_in_minutes": 20
    },
    {
      "label": "test planner",
      "key": "test-planner",
      "command": "bash tools/ci/test_pkg.sh planner",
      "agents": {
        "queue": "linux-amd64"
      },
      "timeout_in_minutes": 20
    }
  ]
}
```

Buildkite accepts YAML or JSON on standard input for `pipeline upload`. The changed-package script is assumed to exist and print package names on one line. If the generator cannot determine the affected set, it should fail safe by emitting steps for everything.

#### Agent Hook for Bench Safe State

Agent-level hooks are installed on the agent host by an administrator, so they are outside the control of pipeline authors.

**Example**

```bash
#!/usr/bin/env bash
# /etc/buildkite-agent/hooks/pre-exit  (agent-level hook, owned by root)
set -uo pipefail

# Agent tags are exposed to jobs as BUILDKITE_AGENT_META_DATA_<KEY>
if [[ "${BUILDKITE_AGENT_META_DATA_QUEUE:-}" == hil-* ]]; then
  /opt/bench/bench_safe_state.sh || echo "WARNING: safe-state routine failed" >&2
fi
```

Security notes:

- Agent configuration can restrict command evaluation, plugins, and repository-local hooks (options such as `no-command-eval`, `no-plugins`, and `no-local-hooks`; verify current names). Bench agents should disable what they do not need, and use pipeline upload from trusted definitions only.
- Isolate bench agents in their own queue or cluster with a separate agent token.
- The `pre-exit` hook runs even after job failure, but cannot run if the agent host loses power. The bench needs independent safety logic.

### Other Platforms Worth Knowing

| Platform | Notable traits |
| --- | --- |
| Azure Pipelines | YAML pipelines with stages, jobs, templates, deployment jobs, and environments; integrates with Azure DevOps and GitHub |
| CircleCI | Hosted-first YAML platform with reusable config packages (orbs) and self-hosted runner options |
| TeamCity | JetBrains server with strong build chain and Kotlin DSL configuration |
| Tekton | Kubernetes-native pipeline resources suited to platform teams building their own CI |
| Argo Workflows / Argo CD | Kubernetes workflow engine and GitOps deployment controller, often combined with another CI platform |
| Drone / Woodpecker | Lightweight container-native CI |
| Dagger | Programmable pipelines in general-purpose languages, executed in containers and runnable on any CI platform |

### Comparative Analysis

Ratings in this table are qualitative characterizations, not benchmarks, and depend on how each platform is deployed.

| Dimension | GitHub Actions | GitLab CI/CD | Jenkins | Buildkite |
| --- | --- | --- | --- | --- |
| Setup effort (hosted use) | Very low | Low | High (you deploy everything) | Low for control plane; you provision agents |
| Ongoing operations burden | Low (hosted) to moderate (self-hosted runners) | Low (SaaS) to high (self-managed) | High | Moderate (agents only) |
| Source host coupling | GitHub | GitLab | None | None |
| Self-hosted execution | Yes | Yes | Yes (default model) | Yes (default model) |
| Fully self-managed control plane | GitHub Enterprise Server | GitLab Self-Managed | Yes | No (control plane is vendor-hosted; verify for enterprise options) |
| Air-gapped lab support | Via GHES and self-hosted runners | Via self-managed GitLab | Strong | Limited by need to reach the hosted control plane |
| Dynamic pipeline generation | Limited (generated matrices) | Strong (child pipelines) | Strong (Groovy, Job DSL) | Strong (pipeline upload) |
| Scarce-hardware locking | Runner labels plus `concurrency` | `resource_group` | Lockable Resources plugin | `concurrency_group` plus queues |
| Reuse model | Reusable workflows, actions | Includes, components | Shared libraries | Plugins, generators |
| Ecosystem of prebuilt integrations | Very large | Large | Very large (plugins) | Moderate |
| Built-in registry and environments | Packages, environments | Registry, environments | Via plugins | Not core |
| Governance controls | Rulesets, environments, required workflows (plan-dependent) | Protected resources, approvals, compliance features (tier-dependent) | Role-based plugins, folders, JCasC | Clusters, teams, pipeline permissions |
| Supply-chain exposure | Marketplace actions | Includes and images | Plugins | Plugins and hooks |

#### Licensing and Cost Models (Qualitative)

| Platform | Typical cost drivers |
| --- | --- |
| GitHub Actions | Seat-based plans plus per-minute usage for GitHub-hosted runners; self-hosted runners cost your infrastructure |
| GitLab CI/CD | Tiered subscriptions; compute minutes on shared runners; self-hosted runners cost your infrastructure |
| Jenkins | No license fee for the open-source project; costs are infrastructure and engineering time (commercial distributions exist) |
| Buildkite | Subscription based on plan and usage; agents cost your infrastructure (or hosted-agent usage) |

Pricing, included allowances, and tier features change often. Consult current vendor pages before budgeting.

### Robotics and Automation Considerations

| Concern | What to look for | Platform notes |
| --- | --- | --- |
| HIL bench exclusivity | Mutual exclusion, FIFO ordering, safe-state cleanup | One runner per bench on GitHub; `resource_group` on GitLab; `lock` on Jenkins; `concurrency_group` or single-agent queue on Buildkite |
| Bench routing | Labels that map a job to a specific bench or bench type | `runs-on` labels, `tags`, node labels, queues |
| Lab network restrictions | Outbound-only connectivity from bench to control plane | All four support outbound-initiated agents; Jenkins SSH launchers do not |
| Untrusted code on hardware | Isolate bench runners from forks and unreviewed branches | Protected runners (GitLab), runner groups and trigger restrictions (GitHub), exclusive nodes (Jenkins), dedicated clusters or queues (Buildkite) |
| Multi-architecture builds | Native amd64 and arm64 execution | Matrix plus architecture-labeled runners on every platform; emulation is acceptable for functional checks, not timing evidence |
| GPU simulation | Separate GPU runner pool with scheduling and idle cost control | Dedicated labels or queues; autoscaling through Kubernetes or cloud templates |
| Large artifacts and datasets | Object storage with versioned references | Avoid pushing recorded sensor logs through CI caches or artifact stores sized for small files |
| Evidence retention | Retain test reports and signed artifacts for the required period | Platform artifact retention may be shorter than regulatory needs; copy release evidence to controlled archival storage |
| Long-lived releases | Rebuild old releases on the original pipeline | Keep the pipeline definition in the repository, pin builder images and shared templates |
| Signing keys | Keys available only to protected release jobs | Protected environments and variables; OIDC to external KMS; dedicated release queue |
| Simulation reproducibility | Pinned simulator, seeded randomness, simulated time | Platform-independent; enforce with scripts and builder images |

### Runner and Agent Infrastructure

#### Hosted versus Self-Hosted Execution

| Option | Advantages | Disadvantages |
| --- | --- | --- |
| Vendor-hosted runners | No machine management, clean ephemeral VMs, quick start | Cannot attach hardware, limited customization, per-minute cost |
| Self-hosted persistent hosts | Hardware access, warm caches, low marginal cost | State accumulation, patching burden, risk of cross-job contamination |
| Self-hosted ephemeral (VM or pod per job) | Clean state per job, elastic capacity | Provisioning latency, orchestration complexity |
| Hybrid | Hosted for general work, self-hosted for hardware and GPUs | Two operating models to maintain |

#### Capacity Mathematics

**Concurrency required.** By Little's law, the average number of jobs in the system equals the arrival rate times the average time in the system. For jobs arriving at rate $\lambda$ per hour with mean duration $D$ hours, the average number of concurrently running jobs is:

$$L = \lambda D$$

A team starting 120 jobs per hour with 12-minute average duration needs about $120 \times 0.2 = 24$ concurrent executors on average, plus headroom for bursts.

**Bench utilization and waiting time.** For $c$ benches each completing $\mu$ jobs per hour, with arrival rate $\lambda$:

$$\rho = \frac{\lambda}{c\mu}$$

In the single-server M/M/1 model (Poisson arrivals, exponential service times), the mean wait in queue is:

$$W_q = \frac{\rho}{\mu(1-\rho)}$$

With $\lambda = 2.4$ jobs per hour and $\mu = 3$ jobs per hour (20-minute jobs) on one bench, $\rho = 0.8$ and $W_q = 0.8 / (3 \times 0.2) \approx 1.33$ hours (80 minutes). Adding a second bench lowers utilization to $0.4$. Real bench jobs often have more regular durations than the exponential assumption, and deterministic service times roughly halve mean waiting in the M/D/1 model, so treat these numbers as a conservative planning estimate.

**Self-hosted break-even.** Let $M$ be monthly build minutes, $r$ the vendor-hosted per-minute rate for a comparable machine, $N$ self-hosted machines each costing $k$ per month, and $F$ fixed monthly operations cost. Self-hosting is cheaper when:

$$M > M^{*} = \frac{Nk + F}{r}$$

The utilization needed at break-even is $u^{*} = M^{*} / (N \cdot T)$, where $T$ is the minutes per machine per month (43,200 for a 30-day month).

**Example**

```python
#!/usr/bin/env python3
"""capacity_model.py - illustrative planning arithmetic for CI infrastructure."""
import json


def avg_concurrent_jobs(arrivals_per_hour: float, mean_job_minutes: float) -> float:
    return arrivals_per_hour * (mean_job_minutes / 60.0)          # Little's law


def utilization(arrivals_per_hour: float, service_per_hour: float, servers: int) -> float:
    return arrivals_per_hour / (servers * service_per_hour)


def mm1_mean_wait_minutes(arrivals_per_hour: float, service_per_hour: float) -> float:
    rho = arrivals_per_hour / service_per_hour
    if rho >= 1:
        return float("inf")
    return 60.0 * rho / (service_per_hour * (1.0 - rho))


def break_even_minutes(nodes: int, monthly_node_cost: float,
                       fixed_ops_cost: float, hosted_rate_per_min: float) -> float:
    return (nodes * monthly_node_cost + fixed_ops_cost) / hosted_rate_per_min


if __name__ == "__main__":
    nodes, month_minutes = 4, 43_200
    m_star = break_even_minutes(nodes, 300.0, 1500.0, 0.05)       # assumed illustrative costs in USD
    result = {
        "avg_concurrent_jobs": round(avg_concurrent_jobs(120, 12), 1),
        "bench_utilization_1_bench": round(utilization(2.4, 3.0, 1), 4),
        "bench_mean_wait_minutes_1_bench": round(mm1_mean_wait_minutes(2.4, 3.0), 1),
        "bench_utilization_2_benches": round(utilization(2.4, 3.0, 2), 4),
        "break_even_build_minutes_per_month": round(m_star, 1),
        "break_even_utilization": round(m_star / (nodes * month_minutes), 4),
    }
    print(json.dumps(result, indent=2))
```

**Output**

```json
{
  "avg_concurrent_jobs": 24.0,
  "bench_utilization_1_bench": 0.8,
  "bench_mean_wait_minutes_1_bench": 80.0,
  "bench_utilization_2_benches": 0.4,
  "break_even_build_minutes_per_month": 54000.0,
  "break_even_utilization": 0.3125
}
```

The cost inputs (300 USD per node, 1,500 USD fixed operations, 0.05 USD per minute) are assumptions chosen to show the method, not vendor prices. The result says self-hosting wins only above roughly 31 percent sustained utilization under those assumptions. Hardware access, not cost, usually forces self-hosting in robotics.

#### Ephemeral Execution and Startup Cost

Per-job latency is the sum of waiting, provisioning, and running:

$$T_{\text{job}} = t_{\text{queue}} + t_{\text{provision}} + t_{\text{run}}$$

Ephemeral runners eliminate state leakage but add $t_{\text{provision}}$. Warm pools of pre-provisioned idle runners trade idle cost for lower latency. Pre-baked machine images and pre-pulled builder images reduce $t_{\text{provision}}$ substantially.

### Security Comparison

All CI systems hold powerful credentials and run code from many authors. The control families are the same everywhere, and the failure modes differ.

| Control | GitHub Actions | GitLab CI/CD | Jenkins | Buildkite |
| --- | --- | --- | --- | --- |
| Least-privilege job credentials | `permissions` per workflow or job | Job tokens with scoped access; protected variables | Credentials scoped by folder and ID; bind per step | Agent tokens per cluster; secrets scoped per pipeline |
| Short-lived cloud identity | OIDC tokens | `id_tokens` | Depends on plugins; verify | OIDC tokens |
| Protecting release secrets | Environment secrets with reviewers and branch rules | Protected variables and environments | Folder-scoped credentials and approval steps | Dedicated release queue or cluster |
| Untrusted contributions | Fork PRs run without secrets by default; avoid privileged triggers such as `pull_request_target` for untrusted code | Fork or external merge request pipelines have restricted variable access; use protected branches and runners | Multibranch trust policies; Script Security sandbox | Do not auto-build untrusted forks on privileged agents |
| Third-party code risk | Marketplace actions | Includes and images | Plugins | Plugins and hooks |
| Pinning | Actions to commit SHA; images to digest | Includes to immutable `ref`; images to digest | Plugin versions; shared library refs | Plugin versions; images to digest |
| Runner and agent isolation | Ephemeral runners, runner groups | Protected runners, executor choice | Zero controller executors, exclusive nodes | Clusters, queues, restricted agent features |
| Audit logging | Organization audit log | Audit events (scope depends on tier) | Audit plugins; system logs | Audit logs (plan-dependent) |

#### Platform-Specific Pitfalls

- **GitHub Actions:** Untrusted values (pull request titles, branch names) interpolated directly into `run:` scripts allow command injection. Pass them through `env:` instead. Triggers that run in the base repository context can expose secrets if they check out and execute fork code.
- **GitLab CI/CD:** Pipelines on unprotected branches can reach shared runners; mark release runners as protected and use tags to confine hardware jobs. Docker-in-Docker with privileged mode weakens isolation.
- **Jenkins:** Plugin vulnerabilities and misconfigured script approval are recurring risks. Run builds off the controller, keep the sandbox enabled, and apply security advisories promptly.
- **Buildkite:** Repository-level hooks and plugins execute with the agent's privileges. Restrict them on privileged agents, and treat any pipeline that can upload steps as able to run commands on its queue.

**Example: Expression Injection Fix (GitHub Actions)**

Vulnerable:

```yaml
- run: echo "Title: ${{ github.event.pull_request.title }}"
```

Safer:

```yaml
- env:
    PR_TITLE: ${{ github.event.pull_request.title }}
  run: echo "Title: $PR_TITLE"
```

In the first form, the title text becomes part of the script before the shell runs. In the second, the value reaches the shell only as data.

### Portability and Migration Strategy

Pipelines coupled tightly to one platform's syntax are costly to move. A defensive design keeps the platform thin:

1. **Scripts hold the logic.** Put build, test, packaging, flashing, and rollout in versioned scripts (for example `tools/ci/*.sh`) that run the same on a laptop and in CI.
2. **YAML orchestrates only.** Platform files declare triggers, job graph, runner selection, secrets, and approvals.
3. **Builder images carry the toolchain.** A pinned container image makes the environment portable across all four platforms.
4. **Thresholds in version-controlled files.** Scripts read coverage minimums and scenario criteria, not YAML.
5. **Artifacts and evidence follow a platform-neutral layout.** Reports use open formats such as JUnit XML, SARIF, and CycloneDX or SPDX.
6. **Optional portable pipeline layer.** Tools such as Dagger define the pipeline in a general-purpose language, with the CI platform acting as a trigger.

#### Migration Steps

| Step | Activity |
| --- | --- |
| 1. Inventory | List pipelines, triggers, secrets, runners, integrations, required checks, and notification routes |
| 2. Extract logic | Move inline YAML or Groovy behavior into scripts |
| 3. Map concepts | Use the concept mapping table to translate stages, matrices, locks, and approvals |
| 4. Recreate infrastructure | Provision runners or agents, labels, secrets, and environments |
| 5. Dual-run | Run old and new pipelines on the same commits and compare results, durations, and artifacts |
| 6. Validate gates | Run negative tests to prove failing inputs turn the new pipeline red |
| 7. Cut over | Switch required status checks and release triggers; keep the old system read-only for a defined period |
| 8. Retire | Remove old credentials, runners, and webhooks; archive historical evidence |

Features without direct equivalents need explicit design decisions. Examples include Jenkins shared libraries with arbitrary Groovy, GitHub Marketplace actions, GitLab merge trains, and Buildkite dynamic uploads.

### Platform Selection

No platform wins universally. A structured approach helps make the trade-offs explicit.

```mermaid
flowchart TD
    A["Start: where is source code hosted?"] --> B{"Already on GitHub or GitLab?"}
    B -->|GitHub| C{"Hardware labs or heavy dynamic pipelines?"}
    B -->|GitLab| D["GitLab CI/CD is the default candidate"]
    B -->|Other or mixed| E{"Need fully self-managed control plane?"}
    C -->|No| F["GitHub Actions with hosted and self-hosted runners"]
    C -->|Yes, modest| G["GitHub Actions with dedicated bench runners and concurrency controls"]
    C -->|Yes, extensive| H["Consider Buildkite or Jenkins for execution orchestration"]
    E -->|Yes| I["Jenkins or self-managed GitLab"]
    E -->|No| J["Buildkite or hosted option matching the source host"]
    D --> K{"Strict air-gap or sovereignty needs?"}
    K -->|Yes| L["Self-managed GitLab with self-hosted runners"]
    K -->|No| M["GitLab SaaS with self-hosted runners for hardware"]
```

This flow is a heuristic, not a rule. Hybrid arrangements are common, such as a source-host-native platform for pull-request checks plus a separate orchestrator for HIL campaigns.

#### Weighted Decision Matrix

Score each platform on weighted criteria:

$$S_p = \sum_{i} w_i \, s_{p,i}, \qquad \sum_i w_i = 1$$

where $w_i$ is the weight of criterion $i$ and $s_{p,i}$ is platform $p$'s score on it (1 to 5).

**Example**

[Speculation] The scores below are invented for a hypothetical team (code on GitHub, HIL labs behind a firewall, small platform team). They illustrate the method and are not measurements of the platforms.

| Criterion | Weight | GitHub Actions | GitLab CI | Jenkins | Buildkite |
| --- | --- | --- | --- | --- | --- |
| Source-host integration | 0.20 | 5 | 3 | 3 | 4 |
| HIL and scarce-resource handling | 0.20 | 3 | 4 | 4 | 5 |
| Low operational burden | 0.20 | 5 | 3 | 2 | 4 |
| Extensibility and dynamic pipelines | 0.15 | 3 | 4 | 5 | 5 |
| Governance and security controls | 0.15 | 4 | 4 | 3 | 4 |
| Cost predictability at scale | 0.10 | 3 | 3 | 4 | 3 |
| **Weighted score** | 1.00 | **3.95** | **3.50** | **3.40** | **4.25** |

The ranking is sensitive to weights. If operational burden weighed 0.40 and HIL handling 0.05, GitHub Actions would likely rise. Run a sensitivity check by varying weights before trusting any ranking, and validate the top candidates with a pilot on a real pipeline before committing.

#### Requirements Checklist for Selection

- Where is source hosted, and which merge or pull request workflow is mandatory?
- Which execution targets are needed (architectures, GPUs, HIL benches, macOS, Windows)?
- Can the control plane be vendor-hosted, or must it be self-managed or air-gapped?
- How are scarce resources scheduled and locked?
- What identity and secret management model is required (OIDC, external vault)?
- What audit, retention, and evidence requirements apply (regulated or safety contexts)?
- What is the platform team's capacity to operate infrastructure?
- What are the expected build minutes, concurrency, and growth?
- How easily can the pipeline logic be moved elsewhere (script portability)?

### Observability and Operations

Whatever the platform, track these signals:

| Signal | Why it matters |
| --- | --- |
| Queue time (separate from run time) | Shows capacity shortfalls, especially for benches and GPUs |
| Median and 95th-percentile pipeline duration | Reveals critical-path regressions |
| Mainline success rate | $\text{SR} = N_{\text{green}} / N_{\text{runs}}$; a drop signals instability or flakiness |
| Rerun rate | Reruns that turn red into green indicate flaky tests or infrastructure problems |
| Time to repair a broken mainline | Measures stop-the-line discipline |
| Runner or agent utilization | Guides autoscaling and right-sizing |
| Cost per run | Weights compute minutes by runner type, especially GPU and bench time |

Operational practices common to all platforms:

- **Version everything.** Pipeline definitions, builder images, controller or runner configuration, and shared templates belong in version control.
- **Upgrade deliberately.** Test new runner, agent, or plugin versions on a canary pool before wide rollout. GitLab Runner and GitLab server versions have compatibility expectations; Jenkins plugins must match the core version.
- **Patch builder images on a schedule** and rebuild them through their own pipeline.
- **Rotate credentials** and prefer short-lived identity tokens.
- **Set timeouts everywhere,** so a hung simulation cannot hold a bench indefinitely.
- **Expire artifacts deliberately.** Keep intermediate artifacts briefly and copy release evidence to controlled long-term storage.
- **Document the runbook** for stuck runners, offline benches, and credential compromise.

### Common Anti-Patterns

| Anti-pattern | Why it harms | Remedy |
| --- | --- | --- |
| Choosing a platform by popularity alone | Misses hardware, network, or governance needs | Gather requirements first, then pilot |
| All logic in YAML or Groovy | Locks in the platform and resists local testing | Thin definitions, thick scripts |
| Hand-configured Jenkins controller | Unreproducible, fragile upgrades | Container image, pinned plugins, JCasC, tested backups |
| Builds running on the Jenkins controller | Jobs can reach controller secrets and configuration | Zero controller executors, build on agents |
| Unpinned third-party actions, includes, or plugins | Silent upstream change alters or compromises builds | Pin to SHAs, digests, or immutable tags |
| Hardware runners reachable from forks | Untrusted code can command real actuators | Protected runners, trusted triggers only, dedicated queues |
| Persistent runners with accumulated state | Order-dependent failures and credential leakage | Ephemeral runners, or explicit cleanup and reset |
| Caches required for correctness | A cold cache changes results | Treat caches as optimization only |
| No timeouts | Hung jobs block scarce hardware | Timeouts on every job |
| Blind automatic retries | Hides intermittent defects and wastes bench time | Retry only classified infrastructure failures |
| Relying on cleanup steps alone for bench safety | Runner crash skips cleanup | Hardware watchdogs and emergency stops independent of CI |
| Many required checks tied to job names | Renames break branch protection | One aggregate gate job as the required check |
| Ignoring artifact retention limits | Evidence disappears before audits | Archive release evidence in controlled storage |
| Treating platform features as stable | Pipelines break after platform changes | Track release notes; verify before upgrading |

### Worked Scenario: Selecting and Configuring a Platform for an AMR Team

**Context.** A company builds autonomous mobile robots (AMRs). Code lives on GitHub. The team maintains a ROS 2 monorepo, builds for amd64 and arm64, runs GPU simulation, and operates three HIL benches in a lab network with outbound-only access. A two-person platform team supports 30 engineers. Release approval must be recorded for audit. (The numbers are illustrative.)

**Step 1: Requirements.**

- Pull-request feedback within about 15 minutes.
- Exclusive, ordered access to three benches.
- Signed artifacts with provenance and SBOM.
- No untrusted code on bench machines.
- Approval records retained for the audit period.
- Minimal infrastructure operations.

**Step 2: Candidate evaluation.** The team scores platforms with a weighted matrix, then runs a one-week pilot of two candidates: GitHub Actions with self-hosted bench runners, and Buildkite with bench queues. Both run the same `tools/ci/*.sh` scripts, so the pilot compares platform behavior rather than rewritten logic.

**Step 3: Pilot findings** (hypothetical). The GitHub-native option gives the best pull-request experience and lowest operations load. Bench scheduling works with one ephemeral runner per bench and `concurrency` groups, but the team needs ordered queues across three equivalent benches, which a single `concurrency` group does not provide cleanly. Buildkite's queue model handles pooled benches naturally, but requires more infrastructure and an additional vendor.

**Step 4: Decision.** The team adopts GitHub Actions for pull-request and mainline pipelines, and uses a pooled bench strategy: each bench runs a self-hosted runner with a shared label `hil-pool`, so GitHub assigns waiting HIL jobs to whichever bench is free. A runner executes one job at a time, so the pool provides exclusion without explicit locks. Per-bench labels remain for jobs that need a specific bench.

**Step 5: Capacity check.** With 2.4 HIL jobs per hour and 3 jobs per hour per bench, one bench would run at $\rho = 0.8$. Three pooled benches give $\rho = 0.27$, leaving headroom.

**Step 6: Security design.**

- HIL jobs trigger only on pushes to `main` and release tags.
- The bench runner group is restricted to the one repository.
- Release signing uses OIDC with a dedicated protected environment requiring named reviewers.
- Third-party actions are pinned to commit SHAs, and a pin-check job fails the pipeline on tags.

**Step 7: Evidence.** The release job copies the test reports, SBOM, signatures, and pipeline run identifier into controlled archival storage and records the commit SHA and workflow version in the release manifest.

**Step 8: Review.** After a quarter, the team reviews queue time, rerun rate, and bench utilization. If pooled bench scheduling becomes insufficient, the portable scripts and builder images make adding a Buildkite queue for HIL campaigns an incremental change rather than a rewrite.

### Practical Checklist

- Requirements were gathered (source host, hardware, network, governance, operations capacity) before comparing platforms.
- A pilot ran on a real pipeline with real runners.
- Pipeline logic lives in versioned scripts that run locally and in CI.
- Builder images are pinned by digest and rebuilt on a schedule.
- Third-party actions, includes, plugins, and shared templates are pinned to immutable references.
- Bench runners and agents are isolated, restricted to trusted triggers, and cleaned between jobs.
- Scarce resources use platform-appropriate locking or single-runner queues.
- Hardware safety does not depend on CI cleanup steps.
- Credentials are least-privilege and short-lived, and release secrets are limited to protected environments.
- Every job has a timeout.
- One aggregate gate serves as the required status check.
- Release evidence is archived beyond platform retention limits.
- Runner, agent, and controller versions are upgraded through a canary path.
- Queue time, duration, rerun rate, and utilization are tracked.
- Volatile platform facts (features, tiers, limits, pricing) are re-verified before decisions.

### Facts to Re-Verify Before Committing

| Item | Why it changes |
| --- | --- |
| Hosted runner labels, Arm availability, and machine sizes | Vendors add and retire runner types |
| `concurrency` queue semantics on GitHub Actions | Queueing behavior may be extended |
| Environment protection rules by plan and repository visibility | Plan-dependent |
| GitLab feature tiers (compliance, security, approvals) | Tier-dependent |
| GitLab runner creation and authentication workflow | Changed across recent versions |
| Variable expansion in GitLab `tags` | Version-dependent |
| Jenkins plugin names, schema fields, and `abortPrevious` support | Core and plugin version-dependent |
| Buildkite hosted agents, clusters, and secrets features | Product and plan evolution |
| Buildkite retry `exit_status` semantics and agent flags | Agent version-dependent |
| Artifact and log retention limits | Platform and plan-dependent |
| Pricing and included usage | Changes frequently |

**Conclusion**

GitHub Actions, GitLab CI/CD, Jenkins, and Buildkite implement the same core model: events trigger pipelines, a control plane builds a job graph, and runners or agents execute jobs. They differ in who operates each plane, how tightly they integrate with a source host, how reuse and governance work, and how much they leave for you to assemble. GitHub Actions and GitLab CI/CD offer the most integrated experience when their source hosts are already in use. Jenkins offers maximum control and extensibility at the cost of operating the controller and plugin ecosystem. Buildkite offers a vendor-run control plane with execution entirely on infrastructure you control, which suits private networks, GPUs, and hardware benches. For robotics, the deciding factors are usually hardware scheduling, network constraints, untrusted-code isolation, and evidence retention rather than YAML syntax. Teams that keep logic in portable scripts, pin their dependencies, isolate hardware-attached execution, and measure queue time and reliability retain the freedom to change platforms as needs evolve.

**Related Topics**

- Pipeline Design and Pipeline as Code
- Runner and Agent Infrastructure: Autoscaling, Ephemeral Execution, and Images
- Hardware-in-the-Loop Test Infrastructure and Bench Scheduling
- Build Systems and Reproducible Builds (colcon, CMake, Bazel, Yocto)
- Container Builder Images and Multi-Architecture Builds
- Secrets Management and OIDC Federation in CI
- Software Supply Chain Security (SBOM, Signing, Provenance, SLSA)
- Policy as Code for CI Governance (Open Policy Agent, Conftest)
- Merge Queues, Merge Trains, and Branch Protection
- Test Sharding, Selection, and Flakiness Management
- Artifact Management and Release Evidence Retention
- Jenkins Configuration as Code and Shared Libraries
- Dynamic and Generated Pipelines for Monorepos
- Migrating Between CI Platforms