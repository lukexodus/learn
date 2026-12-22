## Dependency Resolution and Version Pinning


### Overview

**Dependency resolution** is the process of choosing a concrete version for every package a project needs, directly or transitively, so that all declared constraints hold simultaneously. **Version pinning** is the practice of recording those chosen versions (and ideally content hashes) so that later builds reproduce the same dependency set instead of re-resolving to whatever is newest.

In robotics and automation projects, a single product commonly combines OS packages (apt, ROS 2 binaries), Python environments, C and C++ libraries (Conan, vcpkg, CMake `FetchContent`), Rust crates, and firmware SDKs. Each ecosystem has its own resolver, so drift in any layer can silently change behavior of a control loop, a perception model, or a motion planner. Robots also stay deployed for years, are frequently offline, and must be reproducible from a commit for incident analysis and certification.

**Key Points**

- A **constraint** (a range such as `>=1.2,<2`) expresses *compatibility*. A **pin** (an exact version, plus hash) expresses *reproducibility*. Both are needed, at different places.
- **Manifests** (human-edited) hold constraints. **Lockfiles** (tool-generated) hold the resolved result. Commit both for applications and deployable artifacts.
- Resolvers differ: some allow only one version of a package per environment, others allow several coexisting versions. This changes what "conflict" means.
- Tool behavior, flag names, and defaults change between versions. Verify against the tool versions pinned in your CI.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Direct dependency** | Declared by the project itself |
| **Transitive dependency** | Required by a dependency, not declared by the project |
| **Dependency graph / DAG** | Packages as nodes, requirements as edges (normally acyclic, though cycles occur in some ecosystems) |
| **Version constraint** | A predicate over versions (`>=1.2,<2`) |
| **Resolution** | Selecting one version per required package that satisfies all constraints |
| **Lockfile** | Recorded output of resolution (versions, sources, hashes) |
| **Pin** | Exact version requirement (`==1.2.3`, `=1.2.3`) |
| **Constraints file / override** | Restriction or replacement applied to transitive requirements without adding a direct dependency |
| **Diamond dependency** | Two packages require different versions of a shared third package |
| **Yanked release** | A published version marked "do not select by default" while remaining installable when pinned (Cargo, PyPI) |
| **Repository snapshot** | Frozen copy of an index or registry at a point in time |
| **Reproducible build** | Same inputs produce bit-identical (or functionally identical) outputs |

### Semantic Versioning and Its Limits

**Semantic Versioning** (`MAJOR.MINOR.PATCH`) is a convention: a MAJOR bump signals incompatible API changes, MINOR adds backwards-compatible functionality, PATCH fixes bugs. Resolvers treat it as a hint, not a guarantee.

Range semantics per ecosystem:

| Intent | Cargo | pip (PEP 440) | npm-style | Conan 2 | apt (Debian) |
| --- | --- | --- | --- | --- | --- |
| Exact | `=1.2.3` | `==1.2.3` | `1.2.3` | `pkg/1.2.3` | `pkg=1.2.3-1` |
| Compatible release | `^1.2.3` or `1.2.3` | `~=1.2.3` | `^1.2.3` | `pkg/[~1.2]` | (dependency field) |
| Minimum | `>=1.2.3` | `>=1.2.3` | `>=1.2.3` | `pkg/[>=1.2.3]` | `(>= 1.2.3)` |
| Bounded range | `>=1.2, <2` | `>=1.2,<2` | `>=1.2 <2` | `pkg/[>=1.2 <2]` | `(>= 1.2), (<< 2)` |

The Cargo caret range `^1.2.3` denotes the half-open interval:

$$[1.2.3,\ 2.0.0)$$

For `0.x` versions, caret is stricter: `^0.2.3` denotes $[0.2.3,\ 0.3.0)$, and `^0.0.3` denotes only $[0.0.3,\ 0.0.4)$.

**Why SemVer is not sufficient in practice**

- Maintainers make mistakes: a patch release can break behavior, and numerical libraries can change results between minor versions.
- C and C++ have no single ABI story. Recompiling with a different compiler, standard library, or flag set can break binary compatibility even at the same version.
- Robotics-specific hazards: a changed default (PID anti-windup, filter coefficients, message QoS) is technically "compatible" but alters closed-loop behavior. Only tests on the actual system can detect this.
- Some ecosystems use calendar versioning (`2024.05`), epochs (Debian `1:2.3-4`), or distribution-suffixed versions (`2.3-4ubuntu1`), each with different ordering rules.

### The Resolution Problem

#### Formal Statement

Let $P$ be the set of packages and $V_p$ the set of published versions of package $p \in P$. A resolution is a function $x$ that assigns to each *selected* package a single version $x_p \in V_p$ (or $\bot$ for "not selected"), such that:

1. Every root requirement is satisfied.
2. For every selected $p$ at version $v$ and every requirement $(q, C)$ declared by $(p, v)$, either $x_q \in C$ (for $C$ a set of allowed versions) or the requirement is satisfiable by a co-installed alternative (in ecosystems permitting multiple versions).
3. All declared conflicts and exclusions are respected.

General dependency resolution with single-version-per-package semantics is NP-complete, because Boolean satisfiability can be encoded with version choices and conflicts. Real-world resolvers therefore rely on SAT solvers, PubGrub-style conflict-driven learning, or heuristics that work well on typical graphs but can be slow in adversarial cases. The number of candidate assignments grows as roughly:

$$\prod_{p \in P} \left(|V_p| + 1\right)$$

so solvers must prune aggressively using constraint propagation and learned conflicts.

#### Single-Version vs Multi-Version Resolution

| Model | Behavior | Examples |
| --- | --- | --- |
| **Single version per package** | One version must satisfy every requester. Conflicts are hard errors. | pip within one environment, apt, Conan (per graph), Go modules (per major path), CMake `find_package` |
| **Multiple versions coexist** | Incompatible requesters get different copies | Cargo (across incompatible semver-major versions), npm (nested `node_modules`), Nix (distinct store paths) |

Multi-version resolution avoids many conflicts but can duplicate code and create type-identity problems. For example, two copies of a crate defining the same type are distinct types, and passing one where the other is expected fails to compile.

#### Diamond Dependencies

```mermaid
flowchart TD
    APP[robot_app] --> PLAN[motion_planner 2.1]
    APP --> PERC[perception_lib 1.4]
    PLAN --> EIGEN_A["eigen >= 3.3, < 3.5"]
    PERC --> EIGEN_B["eigen >= 3.4, < 4.0"]
    EIGEN_A --> R{Resolver}
    EIGEN_B --> R
    R --> OK["Intersection: eigen >= 3.4, < 3.5 -> pick 3.4.0"]
```

When ranges overlap, the resolver picks a version inside the intersection. When they do not overlap, single-version ecosystems fail, and the developer must relax a constraint, upgrade or patch a dependency, add an override, or vendor a fork.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img" aria-labelledby="t6">
<title id="t6">Version Range Intersection (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Version Range Intersection (svg_diagram)</text>
<line x1="60" y1="220" x2="680" y2="220" stroke="#111" stroke-width="2" />
<text x="60" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">3.2</text>
<text x="170" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">3.3</text>
<text x="290" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">3.4</text>
<text x="410" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">3.5</text>
<text x="540" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">4.0</text>
<text x="660" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">4.1</text>
<rect x="170" y="50" width="240" height="34" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="290" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">planner: &gt;= 3.3, &lt; 3.5</text>
<rect x="290" y="100" width="250" height="34" rx="4" fill="#dcfce7" stroke="#166534" />
<text x="415" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">perception: &gt;= 3.4, &lt; 4.0</text>
<rect x="290" y="150" width="120" height="34" rx="4" fill="#fef9c3" stroke="#854d0e" />
<text x="350" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">feasible set</text>
<line x1="290" y1="84" x2="290" y2="220" stroke="#854d0e" stroke-dasharray="4,3" />
<line x1="410" y1="84" x2="410" y2="220" stroke="#854d0e" stroke-dasharray="4,3" />
</svg>

#### Resolution Algorithms (Conceptual)

| Approach | Idea | Notes |
| --- | --- | --- |
| **Backtracking / greedy newest-first** | Pick the newest candidate for each requirement, backtrack on conflict | Simple, can be slow in pathological cases, error messages are often poor |
| **SAT / CDCL** | Encode as Boolean clauses and use conflict-driven clause learning | Used by libsolv (dnf, zypper, Conda's mamba) and others |
| **PubGrub** | Version-set based conflict-driven algorithm that produces human-readable failure explanations | Used by Dart's pub, and adopted by uv and Poetry-related projects [Inference: details vary by tool version] |
| **Minimal Version Selection (MVS)** | Choose the *minimum* version satisfying all declared lower bounds. No solver search needed. | Go modules. Deterministic without a lockfile, but relies on maintainers declaring accurate minimums |
| **Content-addressed, no global resolution** | Each derivation names exact inputs | Nix: resolution is done at pin time (flake lock), not at build time |

**Preference policies** matter as much as the algorithm: most resolvers prefer the *newest* satisfying versions, some allow "lowest-direct" testing (verify that declared lower bounds actually work), and some prefer versions already in the lockfile to minimize churn.

### Version Pinning Strategies

| Strategy | What is fixed | Pros | Cons |
| --- | --- | --- | --- |
| **Floating ranges only** | Nothing (resolved at every install) | Automatic bug and security fixes | Non-reproducible, surprise breakages |
| **Manifest ranges + lockfile** | Exact resolved graph | Reproducible, upgrades are deliberate | Requires lockfile maintenance |
| **Exact pins in the manifest** | Direct dependencies only | Simple | Transitive dependencies still float without a lockfile |
| **Pins with hashes** | Versions plus artifact contents | Detects tampered or replaced artifacts | Must regenerate per platform when wheels or binaries differ |
| **Vendoring** | The source of dependencies is copied into the repository | Offline builds, immune to yanks and deletions | Repository bloat, manual updates, license and audit burden |
| **Mirror or snapshot** | The entire index at a date | Consistent view of a whole ecosystem | Requires infrastructure |
| **Content-addressed store (Nix, Bazel)** | Inputs including toolchains | Strongest reproducibility | Learning curve and ecosystem friction |

**Recommended split**

- **Libraries** (reused by other projects): declare *wide but safe* ranges, test against both the lowest and highest supported versions, avoid committing lockfiles that consumers will ignore (convention varies by ecosystem).
- **Applications, robot images, firmware, services**: declare ranges in the manifest, commit the lockfile, and install strictly from it in CI and on the robot.

### Lockfiles Across Ecosystems

| Ecosystem | Manifest | Lock mechanism | Strict-install flag or approach |
| --- | --- | --- | --- |
| Python (pip) | `pyproject.toml`, `requirements.in` | Hash-pinned `requirements.lock` from `pip-compile`; constraints files | `pip install --require-hashes -r requirements.lock` |
| Python (uv, Poetry, PDM) | `pyproject.toml` | `uv.lock`, `poetry.lock`, `pdm.lock` | tool-specific "frozen" or "locked" sync modes [version-dependent] |
| Rust (Cargo) | `Cargo.toml` | `Cargo.lock` (checksums) | `cargo build --locked` |
| Conan 2 | `conanfile.txt` / `conanfile.py` | `conan.lock` (versions and revisions) | `conan install . --lockfile=conan.lock` |
| vcpkg | `vcpkg.json` | `builtin-baseline` commit plus `overrides` | Baseline required for versioning in manifest mode |
| Go | `go.mod` | `go.sum` (hashes) and MVS | `-mod=readonly` (default in recent versions) |
| Nix flakes | `flake.nix` | `flake.lock` | `nix build --no-update-lock-file` |
| Conda | `environment.yml` | `conda-lock` files or `conda list --explicit` | Install from explicit spec URLs |
| apt | Package names and versions | Explicit versions, `apt-mark hold`, apt pinning, snapshot repositories | Install `pkg=version`, or pin a snapshot |
| Bazel (bzlmod) | `MODULE.bazel` | `MODULE.bazel.lock` | `--lockfile_mode=error` [version-dependent] |
| ROS 2 / vcstool | `package.xml`, `.repos` | `.repos` with commit hashes | `vcs import src < robot.repos` |
| CMake `FetchContent` | `CMakeLists.txt` | Commit hash in `GIT_TAG`, or `URL_HASH` | Use hashes rather than branch names |

### Detailed Examples by Ecosystem

#### Python: Ranges to Hash-Locked Pins

```toml
# pyproject.toml
[project]
name = "robot-perception"
version = "0.3.0"
requires-python = ">=3.10,<3.13"
dependencies = [
  "numpy>=1.24,<2",
  "opencv-python-headless>=4.8,<5",
  "pyyaml>=6,<7",
]
```

```bash
python3 -m venv .venv && . .venv/bin/activate
python -m pip install pip-tools

# Resolve once: produce a fully pinned file with hashes
pip-compile --generate-hashes --output-file requirements.lock pyproject.toml

# Install strictly: any unpinned or hash-mismatched package fails
python -m pip install --require-hashes -r requirements.lock

# Later: upgrade one package deliberately
pip-compile --generate-hashes --upgrade-package numpy \
            --output-file requirements.lock pyproject.toml
```

Excerpt of a hash-locked file (illustrative):

```text
numpy==1.26.4 \
    --hash=sha256:<hash-for-wheel-1> \
    --hash=sha256:<hash-for-wheel-2>
    # via robot-perception (pyproject.toml), opencv-python-headless
```

Notes:

- With `--require-hashes`, pip requires *every* requirement, including transitive ones, to be pinned with `==` and hashed.
- Wheels differ per platform (`manylinux` x86-64 vs aarch64), so a lockfile generated on one architecture may lack hashes for another. Generate locks per target platform, or use tools that resolve for multiple platforms at once.
- Use a **constraints file** (`-c constraints.txt`) to bound transitive versions without adding them as requirements.
- Prefer a single controlled index (`--index-url`) over adding `--extra-index-url`, to avoid **dependency confusion** where a same-named public package outranks an internal one.
- On recent Debian and Ubuntu, the system Python is externally managed (PEP 668), so use a virtual environment.

#### Rust: `Cargo.lock` and Feature Unification

```toml
# Cargo.toml
[dependencies]
serde = "1.0"                 # means ^1.0, i.e. >=1.0.0, <2.0.0
nalgebra = ">=0.32, <0.34"
tokio = { version = "1", default-features = false, features = ["rt", "time"] }
```

```bash
cargo generate-lockfile              # resolve and write Cargo.lock
cargo build --release --locked       # error if the lockfile would change
cargo update -p nalgebra --precise 0.32.5   # move one crate to an exact version
cargo tree -d                        # list duplicate versions in the graph
cargo tree -i serde                  # who depends on serde (inverse)
```

Cargo resolves per semver-compatible range, so a graph can contain `rand 0.7` and `rand 0.8` simultaneously. **Features are unified**: if any dependent enables a feature of a crate, it is enabled for all dependents in that build. `resolver = "2"` (the default for edition 2021 and later) changes how features are unified across dev-dependencies, build-dependencies, and targets.

Cargo also supports **yanking**: a yanked version is excluded from new resolutions but remains usable for projects whose `Cargo.lock` already contains it.

#### C and C++: Conan Lockfiles and Revisions

```ini
# conanfile.txt
[requires]
eigen/[>=3.4 <4]
spdlog/[~1.14]
gtest/1.14.0

[generators]
CMakeDeps
CMakeToolchain
```

```bash
conan lock create . -pr:h=profiles/aarch64-linux -pr:b=default
# conan.lock now records exact versions and recipe revisions
conan install . --lockfile=conan.lock -pr:h=profiles/aarch64-linux -pr:b=default
conan lock add --requires=eigen/3.4.0     # adjust the lock deliberately
```

A Conan lockfile records the **recipe revision** as well as the version. Two builds of `eigen/3.4.0` from different recipe revisions can differ (patches, options), so revision pinning gives a stronger guarantee than version pinning. Binary reuse further depends on the **package ID**, derived from settings (OS, architecture, compiler, build type), options, and dependency versions.

Conan supports **overrides** (`self.requires("zlib/1.3.1", override=True)`) to force a version in the graph, and **force** to require a version for a specific consumer. Both bypass conflict detection, so the affected packages should be tested.

#### C and C++: vcpkg Baseline

```json
{
  "name": "robot-motion",
  "version": "0.3.0",
  "builtin-baseline": "<40-char commit SHA of the vcpkg repository>",
  "dependencies": [
    "eigen3",
    { "name": "fmt", "version>=": "10.2.1" }
  ],
  "overrides": [
    { "name": "fmt", "version": "10.2.1" }
  ]
}
```

The **baseline** commit defines the *minimum* version of each port. `version>=` raises the minimum for a specific package, and `overrides` force an exact version. Resolution in vcpkg follows a minimum-version approach: it selects the lowest version satisfying all constraints, with the baseline supplying the floor. Updating the baseline is a deliberate act that changes many resolved versions at once.

#### CMake `FetchContent` and Git Dependencies

```cmake
include(FetchContent)
FetchContent_Declare(
  yaml-cpp
  GIT_REPOSITORY https://github.com/jbeder/yaml-cpp.git
  GIT_TAG        <full 40-char commit hash>    # a tag or branch can move
)
FetchContent_MakeAvailable(yaml-cpp)
```

Pinning to a full commit hash avoids the silent movement of tags and branches. For archive downloads, use `URL_HASH SHA256=<digest>`. Because `FetchContent` has no solver, two dependencies that fetch the same project at different versions will conflict at the CMake target level, and the first declaration wins.

#### System Layer: apt Pinning and Snapshots

```bash
apt-cache policy libeigen3-dev                 # installed and candidate versions
apt-cache madison libeigen3-dev                # all available versions
apt-get install -y libeigen3-dev=3.4.0-2ubuntu2
apt-mark hold libeigen3-dev                    # prevent upgrade
```

```text
# /etc/apt/preferences.d/pin-eigen
Package: libeigen3-dev
Pin: version 3.4.0-2ubuntu2
Pin-Priority: 1001
```

Priority above 1000 permits downgrades to satisfy the pin, so use it deliberately. apt has no lockfile, so reproducibility comes from a pinned base image digest plus one of: explicit package versions, a repository **snapshot** (availability of public snapshot services varies by distribution), or an internal mirror captured at a known date.

#### ROS 2 Workspaces

`package.xml` files declare dependencies by **rosdep key** without versions (`<depend>rclcpp</depend>`). Resolution against system packages happens through `rosdep` and the distribution's apt repositories, so the effective version is determined by the ROS 2 distribution release and the date of the packages. Version control of the workspace's own source uses a `.repos` file:

```yaml
repositories:
  motion_control:
    type: git
    url: https://github.com/example/motion_control.git
    version: 3f2a9c1d5e8b4a7c9d0e1f2a3b4c5d6e7f8a9b0c   # full commit hash
```

Package `package.xml` supports version attributes on dependency tags (`version_gte`, `version_lt`, and similar), which some tools check [Unverified: enforcement differs between rosdep and colcon workflows, so confirm in your setup].

#### Nix and Bazel: Pinning Whole Universes

```nix
inputs.nixpkgs.url = "github:NixOS/nixpkgs/<commit-or-release-branch>";
```

`nix flake lock` records the exact revision and content hash of every input in `flake.lock`. A single `nixpkgs` revision fixes the versions of thousands of packages together.

```python
# MODULE.bazel
bazel_dep(name = "rules_cc", version = "0.0.17")
bazel_dep(name = "googletest", version = "1.15.2")
```

Bazel's bzlmod uses a **minimal-version-selection-style** algorithm across the module graph, together with `MODULE.bazel.lock` and optional `single_version_override` or `archive_override` for forced choices. Module versions shown are illustrative.

### Resolution in Practice: Failure Modes

| Failure | Description | Typical fix |
| --- | --- | --- |
| **Unsatisfiable constraints** | No version of a package satisfies all requirements | Relax a bound, upgrade the constraining dependency, or override |
| **Conflicting transitive requirements** | Diamond with disjoint ranges | Upgrade one side, patch a fork, or isolate one component in a separate environment or process |
| **Backtracking explosion** | Resolver takes minutes or fails to terminate on a large graph | Add tighter lower bounds, use a faster resolver, prune optional extras |
| **Silent minor upgrades** | A lockfile is missing or ignored, a range floats forward | Enforce strict install modes in CI (`--locked`, `--require-hashes`) |
| **Yanked or deleted upstream release** | Pinned version disappears | Mirror or vendor artifacts, keep an internal proxy |
| **ABI mismatch at the same version** | Same version number, different compiler or flags | Encode compiler and options in pins (Conan package ID, vcpkg triplet, Nix derivation) |
| **Platform-specific resolution** | Different wheels or packages on x86-64 vs aarch64 | Per-platform lockfiles |
| **Mixed sources of the same library** | apt's copy and Conan's copy both link into one binary | One source of truth per library per build |
| **Local overrides leak into releases** | Path or editable dependencies committed by accident | CI check that rejects local path sources in release builds |

### Upgrade Strategy and Automation

1. **Treat upgrades as changes**: each dependency bump is a reviewed commit that changes a lockfile.
2. **Automate proposals** with tools such as Renovate or Dependabot, one dependency group per pull request.
3. **Gate with tests**: unit tests, simulation regression suites, sanitizer builds, and (for control code) closed-loop performance benchmarks against tolerances.
4. **Test both bounds** of ranges for libraries: install the *lowest* allowed versions (for instance with resolver "lowest-direct" options where available) and the highest, so that declared minimums are truthful.
5. **Separate security fixes from feature upgrades**: apply security patches quickly through a fast lane, batch feature upgrades on a schedule.
6. **Roll out to hardware progressively**: simulator, bench robot, canary robots, fleet. Keep the previous image available for rollback.

Semantic drift can be modeled as a risk that grows with how long the pinned set diverges from upstream. If $n$ transitive packages each have an independent probability $p$ of a behavior-changing release in a given period, the chance that at least one changes is:

$$1 - (1 - p)^{n}$$

For a graph with hundreds of transitive packages, even a small $p$ makes an unpinned build unlikely to be stable over months, which is the quantitative argument for lockfiles.

### Reproducibility Levels

```mermaid
flowchart LR
    A["Level 0: floating ranges"] --> B["Level 1: manifest ranges + lockfile"]
    B --> C["Level 2: lockfile + hashes + private mirror"]
    C --> D["Level 3: pinned toolchain + sysroot + base image digest"]
    D --> E["Level 4: content-addressed hermetic build (Nix, Bazel)"]
```

| Level | What is controlled | Residual risk |
| --- | --- | --- |
| 0 | Nothing | Any upstream change alters the build |
| 1 | Resolved versions | Artifacts can be replaced or removed upstream |
| 2 | Artifact contents and availability | Compiler, libc, and OS differences |
| 3 | Toolchain and base OS | Timestamps, paths, non-deterministic tools |
| 4 | All inputs hashed and sandboxed | Ecosystem friction, learning curve |

Bit-for-bit output reproducibility also depends on compiler determinism, embedded paths and timestamps, and link order, so validate it empirically for your toolchain [Unverified: behavior varies by compiler and flags].

### Supply Chain Considerations

- **Verify integrity**: hashes in lockfiles (`pip --require-hashes`, `Cargo.lock` checksums, `go.sum`, Nix fixed-output hashes) detect changed artifacts. Hashes do not prove the original artifact was benign.
- **Restrict sources**: use a single internal proxy or mirror (Artifactory, Nexus, a Cargo registry replacement) and block direct public access from CI where practical.
- **Avoid dependency confusion**: never merge private and public indexes with equal priority without namespace controls.
- **Scan continuously**: `pip-audit`, `cargo audit`, distribution security advisories, and generation of an **SBOM** (SPDX or CycloneDX) per release.
- **Review new transitive dependencies**: lockfile diffs in pull requests reveal them, so make lockfile changes reviewable (readable format, no auto-merge for new packages).
- **Plan for yanks and takedowns**: mirrored or vendored artifacts keep pinned builds working.

### Best Practices for Robotics and Automation Projects

- **Pin at every layer**: base image digest, apt versions or snapshot, Python lock with hashes, Conan lockfile or vcpkg baseline, `Cargo.lock`, `.repos` commit hashes, and toolchain versions.
- **Use per-target locks** for x86-64 workstations, aarch64 robots, and microcontroller builds, since the resolved artifacts differ.
- **Install only from locks on deployed machines**, and disable unattended upgrades on robots so fleet behavior changes only through tested image releases.
- **Build once, promote artifacts**: resolve and compile in CI, then deploy the produced wheels, binaries, or images. Do not resolve on the robot.
- **Keep one source per library per build** to avoid duplicate symbols and ODR violations.
- **Encode ABI-relevant settings** (compiler, C++ standard library ABI, build type, floating-point ABI) in the pin, not only the version number.
- **Treat firmware SDKs and vendor blobs as pinned artifacts** with recorded checksums, stored in an internal repository, since upstream URLs may vanish.
- **Test behavior, not just builds**: run simulation and hardware-in-the-loop regression suites on every lock change that touches control, perception, or numerics.
- **Record provenance**: ship lockfiles and an SBOM with each release, so a field incident can be reproduced from the release tag.
- **Prefer bounded ranges** (`>=1.2,<2`) over unbounded ones (`>=1.2`) in manifests, so a future major release cannot enter unnoticed even if the lockfile is regenerated.
- **Document the update policy**: who bumps what, how often, and which checks must pass. Ambiguity here is a common root cause of unreproducible fleets.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Works locally, fails in CI | CI resolves fresh versions, or lockfile not committed | Commit lockfiles, use strict install flags |
| `--require-hashes` error about unpinned requirement | Transitive dependency missing from the lock | Regenerate with `pip-compile --generate-hashes` including all extras |
| Hash mismatch on the robot | Different wheel for aarch64 | Generate per-platform lock or download target wheels explicitly |
| `cargo build --locked` fails | Manifest changed without updating `Cargo.lock` | Run `cargo update` or `cargo generate-lockfile` locally, commit the result |
| Two versions of one crate, type mismatch errors | Duplicate semver-incompatible versions in the graph | `cargo tree -d`, unify versions through upgrades or `[patch]` |
| Conan resolves a different binary than CI | Profile or setting differences change package ID | Store profiles in the repository, use the lockfile |
| vcpkg version conflict | Missing or outdated baseline | Set `builtin-baseline`, add `overrides`, update the baseline deliberately |
| apt installs a newer version than pinned | Pin priority too low, or a higher-priority source | `apt-cache policy`, raise priority or hold the package |
| Resolver hangs or is very slow | Large search space, loose ranges | Tighten bounds, use a faster resolver, split environments |
| Build breaks after upstream release removal | Dependency unavailable | Mirror or vendor artifacts |
| Behavior of controller changes after routine update | Behavior-affecting change in a compatible release | Regression tests on closed-loop metrics, pin and bisect using lockfile history |
| Lockfile churn on every update | Unpinned tool versions or timestamp-dependent generation | Pin the locking tool version, normalize output |

Useful bisecting workflow when a regression appears:

```bash
git log --oneline -- requirements.lock Cargo.lock conan.lock   # lockfile history
git bisect start <bad> <good>
git bisect run ./ci/run_regression.sh                          # rebuild from locks each step
```

### Practical Exercise

**Example**: build a strictly pinned Python and Rust dependency set, then verify reproducibility

```bash
# Python: resolve once, install strictly, verify
python3 -m venv .venv && . .venv/bin/activate
pip install pip-tools
pip-compile --generate-hashes -o requirements.lock pyproject.toml
pip install --require-hashes -r requirements.lock
pip check

# Show where numpy comes from and who requires it
pip show numpy
pip-compile --generate-hashes --annotate -o /tmp/annotated.lock pyproject.toml

# Rust: strict build and duplicate check
cargo generate-lockfile
cargo build --release --locked
cargo tree -d

# Simulate a deliberate upgrade of a single dependency and review the diff
cargo update -p nalgebra
git diff --stat Cargo.lock

# Reproducibility check: two clean builds from the same lock
cargo clean && cargo build --release --locked && sha256sum target/release/servo-driver > a.sha
cargo clean && cargo build --release --locked && sha256sum target/release/servo-driver > b.sha
diff a.sha b.sha && echo "identical"
```

**Output** (abbreviated)

```text
$ pip check
No broken requirements found.

$ cargo tree -d
(no output when the graph has no duplicate versions)

$ git diff --stat Cargo.lock
 Cargo.lock | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

identical
```

Bit-identical output depends on the toolchain, embedded paths, and flags, so the final check may report differences until path-prefix mapping and deterministic settings are configured [Unverified: validate per toolchain]. Timings, messages, and formats vary by tool version.

**Conclusion**

Dependency resolution turns declared *constraints* into a concrete set of versions. Version pinning preserves that result so builds are repeatable. Ranges keep manifests flexible, and lockfiles with hashes, revisions, baselines, and snapshots make outcomes reproducible. Because resolvers differ (single-version versus multi-version, solver-based versus minimal-version selection), understanding each ecosystem's model prevents surprise conflicts and silent drift. For robotics and automation products, where behavior changes can affect physical systems and deployments last for years, the sound approach is to pin every layer per target platform, resolve in CI and deploy artifacts, mirror upstream sources, verify integrity, and gate every dependency change behind simulation and hardware-in-the-loop regression tests.

**Related Topics**

- PubGrub and CDCL-based resolvers, libsolv, and resolver error explanation
- Minimal Version Selection in Go modules and bzlmod
- PEP 440, PEP 508, PEP 621, PEP 668, and `uv` or Poetry lock semantics
- Cargo resolver versions, feature unification, `[patch]`, and `cargo deny`
- Conan 2 lockfiles, package revisions, `conan graph info`, and override versus force
- vcpkg registries, baselines, overlay ports, and binary caching
- Repository snapshots, private mirrors, and artifact proxies (Artifactory, Nexus)
- Software Bill of Materials (SPDX, CycloneDX) and SLSA provenance
- Dependency update automation (Renovate, Dependabot) and policy gates
- Reproducible builds and `diffoscope`
- Hermetic builds with Nix and Bazel
- Firmware and vendor SDK dependency management for embedded targets