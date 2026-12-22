## Release Pipelines and Versioning Automation


### Overview and Motivation

A **release pipeline** is the automated sequence of stages that turns a source-code revision into a versioned, verified, signed, and deployable set of artifacts, and then promotes those artifacts through progressively more realistic and more critical environments. **Versioning automation** is the practice of deriving, assigning, embedding, and validating version identifiers by machine from repository history and metadata, instead of editing version strings by hand.

Robotics and automation raise the stakes compared to typical web services:

- **Heterogeneous artifacts**: a single product release may include container images, Debian packages, microcontroller firmware, operating-system images, calibration files, maps, machine-learning models, and mission schemas.
- **Physical consequences**: a defective release can cause collisions, damaged goods, or downtime on a production line.
- **Hardware coupling**: software versions must be compatible with specific hardware revisions, firmware, and sensors.
- **Mixed-version fleets**: robots update at different times, so several versions coexist and must interoperate.
- **Constrained connectivity and update windows**: robots may be offline, mid-mission, or on limited bandwidth.
- **Safety and compliance evidence**: certified systems need traceability from a deployed binary back to source, tests, and approvals.

**Key Points**

- Build each artifact **once**, then **promote the same immutable artifact** through environments; never rebuild per environment.
- Version identifiers should be **derived from history** (tags, commit messages) and **embedded** in every artifact so any running robot can report exactly what it runs.
- A robot system has **many versioned things** (code, interfaces, firmware, data schemas); define what a "breaking change" means for each.
- Pipeline **gates** (simulation, hardware-in-the-loop, fault-injection, security scans) must be automated and blocking.
- Deployment is **staged** (rings, canaries) with automatic health checks and **rollback**.
- Every release should carry **provenance**: signatures, a software bill of materials, and a release manifest.

---

### Versioning Schemes

#### Semantic Versioning

Semantic Versioning 2.0.0 (SemVer) uses `MAJOR.MINOR.PATCH` with optional pre-release and build-metadata suffixes:

```text
1.4.2
1.5.0-rc.1
1.5.0+build.20261006.3f9a1c2
```

- **MAJOR**: incompatible (breaking) public-interface changes.
- **MINOR**: backward-compatible functionality added.
- **PATCH**: backward-compatible bug fixes.
- **Pre-release** (`-alpha.1`, `-rc.2`): the version is unstable and may not satisfy compatibility expectations of the associated normal version.
- **Build metadata** (`+sha`): ignored when determining precedence.

Precedence ordering example:

```text
1.0.0-alpha < 1.0.0-alpha.1 < 1.0.0-beta < 1.0.0-beta.2 < 1.0.0-rc.1 < 1.0.0 < 1.0.1 < 1.1.0 < 2.0.0
```

SemVer states that versions with major version zero (`0.y.z`) are for initial development and anything may change at any time. Many teams adopt a policy for `0.y.z` such as "breaking change bumps MINOR".

#### Calendar Versioning

Calendar Versioning (CalVer) encodes the release date, e.g., `2026.10.1` (year, month, sequence). It communicates *age* rather than *compatibility*, and suits **fleet-level or product-level releases** where the question is "which monthly release is deployed?" rather than "is the API compatible?".

#### Hybrid Approach (Common in Robotics)

| Level | What is versioned | Typical scheme |
| --- | --- | --- |
| Component | ROS package, library, driver, firmware image | SemVer |
| Interface | Message, service, action, and API definitions | SemVer, treated as the strictest contract |
| Data schema | Calibration format, map format, database schema, mission file | Explicit schema version integer or SemVer |
| System / fleet release | The tested combination of all components | CalVer or an incrementing release name plus a **manifest** |

#### What Counts as a Breaking Change in Robotics

Because the "public interface" of a robot component is broader than function signatures, define it explicitly:

| Change | Typical bump | Reason |
| --- | --- | --- |
| Rename or remove a topic, service, or action | MAJOR | Consumers break |
| Change a message field type, remove a field, change semantic units (m → mm) | MAJOR | Silent misinterpretation is possible |
| Add an optional message field | MINOR | Backward compatible if consumers tolerate it (middleware-dependent) |
| Change default QoS profile incompatible with existing subscribers | MAJOR | Endpoints may fail to match |
| Remove or rename a configuration parameter | MAJOR | Existing configs fail or misbehave |
| Change a parameter default that alters robot motion | MINOR or MAJOR (policy) | Behavioral change even if the interface is the same |
| Change a serial/CAN/fieldbus protocol frame layout | MAJOR | Firmware and host must match |
| Change calibration or map file format without migration | MAJOR | Stored data becomes unreadable |
| Bug fix with no interface change | PATCH |  |
| Change to a safety function's behavior (e.g., stopping distance) | Treat as MAJOR or require re-certification | Safety case impact |

**Unit and semantic changes deserve special attention**: they preserve the type signature but change meaning, so they must be captured by convention, review, or automated schema checks.

#### Version Identity in a Running System

A robot should be able to report:

- Software version (`1.4.2`), build identity (commit hash), and dirty state.
- Firmware versions of every microcontroller.
- Container image **digest** (a content hash, immutable) rather than just a mutable tag.
- Release manifest identifier for the fleet-level release.
- Hardware revision identifiers.

Output of `git describe` illustrates build identity derived from history:

```text
v1.4.2                      # exactly on tag
v1.4.2-17-g3f9a1c2          # 17 commits after tag, at commit 3f9a1c2
v1.4.2-17-g3f9a1c2-dirty    # uncommitted local changes present
```

---

### Conventional Commits and Automatic Version Derivation

The **Conventional Commits** specification structures commit messages so tools can infer the SemVer bump and generate changelogs:

```text
<type>(<optional scope>)<optional !>: <description>

<optional body>

<optional footers>
```

| Commit | Meaning | Bump |
| --- | --- | --- |
| `fix(driver): handle encoder counter wraparound` | Bug fix | PATCH |
| `perf(planner): cache costmap inflation` | Performance improvement | PATCH (policy dependent) |
| `feat(nav): add keepout zone support` | New feature | MINOR |
| `feat(msgs)!: change pose units to meters` | Breaking change marked with `!` | MAJOR |
| Footer `BREAKING CHANGE: topic /cmd renamed to /cmd_vel` | Breaking change in footer | MAJOR |
| `docs`, `chore`, `ci`, `test`, `refactor`, `build` | No release by default | None |

Common types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.

#### Tooling Landscape

| Tool | Role | Notes |
| --- | --- | --- |
| semantic-release | Fully automated version, tag, changelog, publish from commits | Plugin-based; Node ecosystem but usable for any language |
| release-please | Opens and maintains a "release PR" that bumps versions and changelog; merge triggers the release | Human review step before release |
| python-semantic-release | Commit-driven versioning for Python projects |  |
| commitizen | Interactive commit authoring, version bump, changelog |  |
| git-cliff | Changelog generation from Conventional Commits | Configurable templates |
| Changesets | Contributor-written "change files" instead of parsing commits | Good for monorepos with independent package versions |
| setuptools-scm, versioneer | Derive Python package version from git tags at build time | Avoids hand-edited version strings |
| GitVersion | Derives version from branching model and tags |  |
| `catkin_generate_changelog`, `catkin_prepare_release`, `bloom-release` | ROS package changelog, version bump, and release to the ROS distribution index | Part of the ROS release toolchain; workflow details vary by ROS version |

*Tool options and defaults change between versions; verify against current documentation.*

#### Example: Minimal Commit-Driven Version Calculator

This script reads the highest stable `vX.Y.Z` tag, scans commits since then, and prints the next version. It illustrates the logic that tools such as semantic-release implement.

```python
#!/usr/bin/env python3
"""Compute the next SemVer version from Conventional Commits."""
import re
import subprocess
import sys

STABLE_TAG = re.compile(r"^v(\d+)\.(\d+)\.(\d+)$")
HEADER = re.compile(
    r"^(?P<type>[a-z]+)(\((?P<scope>[^)]+)\))?(?P<bang>!)?: (?P<desc>.+)$"
)
BREAKING = re.compile(r"^BREAKING[ -]CHANGE:", re.MULTILINE)

NONE, PATCH, MINOR, MAJOR = 0, 1, 2, 3


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], text=True).strip()


def latest_stable_tag():
    tags = git("tag", "--list", "v*", "--merged", "HEAD").splitlines()
    parsed = []
    for t in tags:
        m = STABLE_TAG.match(t)
        if m:
            parsed.append((tuple(int(x) for x in m.groups()), t))
    if not parsed:
        return None, (0, 0, 0)
    ver, tag = max(parsed)
    return tag, ver


def commits_since(tag):
    fmt = "%H%x1f%s%x1f%b%x1e"
    args = ["log", f"--format={fmt}"]
    if tag:
        args.insert(1, f"{tag}..HEAD")
    raw = git(*args)
    commits = []
    for chunk in raw.split("\x1e"):
        chunk = chunk.strip()
        if not chunk:
            continue
        sha, subject, body = (chunk.split("\x1f") + ["", ""])[:3]
        commits.append((sha, subject, body))
    return commits


def decide_bump(commits) -> int:
    level = NONE
    for _sha, subject, body in commits:
        if BREAKING.search(body):
            level = max(level, MAJOR)
            continue
        m = HEADER.match(subject)
        if not m:
            continue  # non-conventional commits do not trigger a release
        if m.group("bang"):
            level = max(level, MAJOR)
        elif m.group("type") == "feat":
            level = max(level, MINOR)
        elif m.group("type") in ("fix", "perf"):
            level = max(level, PATCH)
    return level


def bump(ver, level):
    major, minor, patch = ver
    if level == MAJOR:
        return (major + 1, 0, 0)
    if level == MINOR:
        return (major, minor + 1, 0)
    if level == PATCH:
        return (major, minor, patch + 1)
    return ver


def main() -> int:
    tag, ver = latest_stable_tag()
    commits = commits_since(tag)
    level = decide_bump(commits)
    if level == NONE:
        print("no releasable changes", file=sys.stderr)
        return 0
    print("v{}.{}.{}".format(*bump(ver, level)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

**Example**

Given the last tag `v1.4.2` and these commits:

```text
fix(driver): handle encoder counter wraparound
feat(nav): add keepout zone support
docs: update README
```

**Output**

```text
v1.5.0
```

Adding `feat(msgs)!: change pose units to meters` would yield `v2.0.0`.

#### Example: semantic-release Configuration

```json
{
  "branches": [
    "main",
    { "name": "rc", "prerelease": "rc" }
  ],
  "plugins": [
    "@semantic-release/commit-analyzer",
    "@semantic-release/release-notes-generator",
    "@semantic-release/changelog",
    ["@semantic-release/git", { "assets": ["CHANGELOG.md", "package.xml"] }],
    "@semantic-release/github"
  ]
}
```

Configuration keys and plugin behavior vary by semantic-release version. For ROS packages, `package.xml` must contain a version of the form `X.Y.Z`; a step that rewrites it (for example, a custom `@semantic-release/exec` command) is typically required.

---

### Release Pipeline Architecture

#### Stages

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" role="img" aria-label="Release pipeline stages">
<title>Release Pipeline Stages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="230" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Release Pipeline Stages (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#eef2f7" stroke="#333333" />
<text x="75" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Source</text>
<text x="75" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">commit, review</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#e3f2fd" stroke="#333333" />
<text x="225" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Build</text>
<text x="225" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hermetic, versioned</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#e8f5e9" stroke="#333333" />
<text x="375" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Verify</text>
<text x="375" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">unit, sim, HIL gates</text>
<rect x="465" y="60" width="120" height="70" rx="8" fill="#fff9c4" stroke="#333333" />
<text x="525" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Package</text>
<text x="525" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">sign, SBOM, manifest</text>
<rect x="615" y="60" width="120" height="70" rx="8" fill="#f3e5f5" stroke="#333333" />
<text x="675" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Promote</text>
<text x="675" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">rings: canary to fleet</text>
<rect x="765" y="60" width="120" height="70" rx="8" fill="#fdf1e3" stroke="#333333" />
<text x="825" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Deploy</text>
<text x="825" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">OTA, health, rollback</text>
<line x1="135" y1="95" x2="163" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="285" y1="95" x2="313" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="435" y1="95" x2="463" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="585" y1="95" x2="613" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="735" y1="95" x2="763" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<path d="M 825 132 L 825 185 L 75 185 L 75 134" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">feedback: telemetry, rollback, hotfix, next commit</text>
</svg>

| Stage | Purpose | Typical activities |
| --- | --- | --- |
| Source | Establish what is being released | Protected branches, code review, signed commits, Conventional Commits lint |
| Build | Produce artifacts reproducibly | Hermetic build in a pinned container, dependency lock files, cross-compilation or multi-architecture builds, version embedding |
| Verify | Gain confidence | Static analysis, unit tests, integration tests, simulation regression, HIL tests, fault-injection suite, performance and real-time latency budgets, license and vulnerability scans |
| Package | Produce the release unit | Image push by digest, signing, SBOM and provenance attestation, release manifest, changelog |
| Promote | Move through environments with gates | Internal fleet, canary ring, broader rings, approvals |
| Deploy | Apply to robots | OTA update, health checks, automatic rollback, telemetry |

#### Core Principles

1. **Build once, promote many**: the artifact tested in simulation and HIL is byte-identical to the one deployed to the fleet. Promotion changes *metadata* (tags, channels, manifests), not content. Rebuilding per environment invalidates test evidence.
2. **Immutability**: published versions are never overwritten. Fixes are new versions.
3. **Reference by digest**: a tag such as `1.4.2` is a mutable pointer unless the registry enforces immutability; a digest (`sha256:...`) identifies content exactly.
4. **Hermetic and reproducible builds**: pinned base images, lock files, fixed toolchain versions, and no network access during build steps where feasible make the same inputs yield the same outputs.
5. **Pipeline as code**: pipeline definitions live in version control with review.
6. **Fast feedback before slow gates**: cheap checks first (lint, unit tests), expensive checks (HIL, long simulations) later, with parallelism.
7. **Idempotent, re-runnable stages**: a failed release job can be retried without producing duplicate tags or artifacts.

#### Branching and Release Models

| Model | Description | Fit |
| --- | --- | --- |
| Trunk-based development | Short-lived branches merged into `main`; releases cut from `main` via tags; incomplete features hidden behind flags | Fast cadence, strong automated testing |
| Release branches | `release/1.4` branch stabilizes and receives only fixes; patches cherry-picked from `main` | Supported long-lived versions (e.g., fleets that update slowly) |
| GitFlow-style | Long-lived `develop` and `main` plus feature, release, hotfix branches | Heavier process; used where release trains are infrequent |

For robot fleets with customers on different supported lines, **release branches with backported fixes** are common. A backport policy (what is eligible, who approves, how many lines are supported) should be explicit.

#### Promotion Flow

```mermaid
flowchart TD
    A["Merge to main"] --> B["CI: build and unit tests"]
    B --> C["Tag release candidate vX.Y.Z-rc.N"]
    C --> D["Build artifacts once, record digests"]
    D --> E["Simulation regression gate"]
    E -->|"fail"| Z["Reject candidate, fix forward"]
    E -->|"pass"| F["HIL and fault-injection gate"]
    F -->|"fail"| Z
    F -->|"pass"| G["Tag stable vX.Y.Z on same commit"]
    G --> H["Sign, SBOM, provenance, release manifest"]
    H --> I["Ring 0: internal test robots"]
    I --> J["Ring 1: canary customer robots"]
    J --> K["Ring 2: general fleet"]
    I -->|"health check fails"| R["Automatic rollback"]
    J -->|"health check fails"| R
    K -->|"health check fails"| R
    R --> Z
```

---

### Release Artifacts in Robotics

| Artifact | Versioning and packaging notes |
| --- | --- |
| OCI container images | Multi-architecture (amd64 for servers, arm64 for embedded computers); tag with SemVer, deploy by digest; keep base images pinned |
| Debian packages for ROS | One package per ROS package with `package.xml` version; published to an apt repository; architecture-specific builds |
| Python wheels / libraries | Version derived from git tags; published to a private index |
| Firmware images (`.bin`, `.hex`, `.elf`) | Embed version in a known header; signed; record compatibility with host software and hardware revision |
| OS images (Yocto, Buildroot, Ubuntu-based) | Image version plus component manifest; often installed to A/B partitions |
| Configuration and parameter sets | Versioned with schema version; validated against schema at deploy time |
| Calibration data and maps | Versioned data with migration scripts; stored separately from code |
| ML models | Versioned with training data identifier, code revision, metrics; stored in a model registry |
| Robot description (URDF/SDF) | Versioned with hardware revision mapping |
| Helm charts / manifests | For cloud and edge back ends |

#### Embedding Version Information

CMake example, deriving the version from git at configure time:

```cmake
execute_process(
  COMMAND git describe --tags --dirty --always
  WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
  OUTPUT_VARIABLE GIT_DESCRIBE
  OUTPUT_STRIP_TRAILING_WHITESPACE
  ERROR_QUIET)
if(NOT GIT_DESCRIBE)
  set(GIT_DESCRIBE "unknown")
endif()
configure_file(${CMAKE_SOURCE_DIR}/version.h.in ${CMAKE_BINARY_DIR}/version.h @ONLY)
```

`version.h.in`:

```c
#pragma once
#define FW_VERSION "@GIT_DESCRIBE@"
```

This runs at configure time only; a build that must refresh the version on every commit needs a custom target or a CI-provided version variable. In CI, passing the computed version explicitly (for example, `-DRELEASE_VERSION=1.5.0`) is more reproducible than calling `git describe` in a shallow clone, which may lack tags.

Runtime reporting (ROS 2, Python): publish version information on a latched-style (transient-local) topic or expose it through diagnostics, so fleet tooling can query it.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, DurabilityPolicy, ReliabilityPolicy
from std_msgs.msg import String
from importlib.metadata import version as pkg_version


class VersionReporter(Node):
    def __init__(self):
        super().__init__("version_reporter")
        qos = QoSProfile(
            depth=1,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
            reliability=ReliabilityPolicy.RELIABLE,
        )
        self.pub = self.create_publisher(String, "system/version", qos)
        msg = String()
        msg.data = f"navigation_stack={pkg_version('navigation-stack')}"
        self.pub.publish(msg)
```

Package name and metadata availability depend on how the package is installed.

#### Runtime Compatibility Checks

Even with disciplined versioning, a robot should verify at startup that its components are compatible, and refuse to enter an unsafe operating mode otherwise.

```python
from packaging.version import Version


def is_compatible(provided: str, required: str) -> bool:
    """SemVer-style check: same MAJOR, provided >= required.
    For 0.y.z, require the same MINOR (initial development)."""
    p, r = Version(provided), Version(required)
    if r.major == 0:
        return (p.major, p.minor) == (r.major, r.minor) and p.micro >= r.micro
    return p.major == r.major and (p.minor, p.micro) >= (r.minor, r.micro)


assert is_compatible("3.4.2", "3.2.0")
assert not is_compatible("4.0.0", "3.2.0")
assert not is_compatible("3.1.9", "3.2.0")
```

Note that the `packaging` library implements PEP 440 version semantics, which differ from SemVer for some pre-release forms; use a SemVer-specific library when strict SemVer precedence matters.

---

### Example: Tag-Triggered Release Pipeline (GitHub Actions)

This workflow illustrates the major stages: verify the tag, build a multi-architecture image once, sign it by digest, run a hardware-in-the-loop gate against that exact digest, then publish a release behind a manual approval.

```yaml
name: release

on:
  push:
    tags:
      - "v[0-9]+.[0-9]+.[0-9]+"
      - "v[0-9]+.[0-9]+.[0-9]+-*"

permissions:
  contents: read

env:
  IMAGE: ghcr.io/${{ github.repository }}/robot-stack

jobs:
  verify-version:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Tag must match package.xml version
        run: |
          TAG="${GITHUB_REF_NAME#v}"
          BASE="${TAG%%-*}"   # strip pre-release suffix; package.xml allows X.Y.Z only
          PKG="$(sed -n 's:.*<version>\(.*\)</version>.*:\1:p' package.xml | head -n1)"
          test "$BASE" = "$PKG" || { echo "Tag $BASE != package.xml $PKG"; exit 1; }
      - name: Unit tests and simulation regression
        run: ./ci/run_tests.sh --suite sim-regression

  build-publish:
    needs: verify-version
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write
      id-token: write       # keyless signing via OIDC
    outputs:
      digest: ${{ steps.push.outputs.digest }}
    steps:
      - uses: actions/checkout@v4
      - uses: docker/setup-qemu-action@v3
      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - id: meta
        uses: docker/metadata-action@v5
        with:
          images: ${{ env.IMAGE }}
          tags: |
            type=semver,pattern={{version}}
      - id: push
        uses: docker/build-push-action@v6
        with:
          context: .
          platforms: linux/amd64,linux/arm64
          push: true
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          provenance: mode=max
          sbom: true
      - uses: sigstore/cosign-installer@v3
      - name: Sign image by digest
        run: cosign sign --yes "${IMAGE}@${{ steps.push.outputs.digest }}"

  hil-gate:
    needs: build-publish
    runs-on: [self-hosted, hil-rig]
    steps:
      - uses: actions/checkout@v4
      - name: Run HIL and fault-injection suite on the exact artifact
        run: ./ci/hil_suite.sh --image "${IMAGE}@${{ needs.build-publish.outputs.digest }}"

  release:
    needs: [build-publish, hil-gate]
    runs-on: ubuntu-latest
    environment: production     # protected environment: required reviewers
    permissions:
      contents: write
    steps:
      - uses: actions/checkout@v4
      - uses: softprops/action-gh-release@v2
        with:
          generate_release_notes: true
          prerelease: ${{ contains(github.ref_name, '-') }}
```

**Design notes**

- Only the digest from `build-publish` flows downstream; later jobs never rebuild.
- The `production` environment can be configured with required reviewers, giving a human approval gate.
- Floating tags such as `latest` or `1.4` are intentionally omitted because mutable tags undermine reproducibility; fleet deployment should reference digests.
- Action versions and input names change over time; pin third-party actions to full commit SHAs and verify against current documentation. Workflow syntax and behavior may vary by CI platform.

---

### Release Manifest (Fleet Bill of Materials)

A **release manifest** records exactly which component versions and digests compose a tested system release, plus compatibility constraints and rollout policy. It is the unit that is promoted and deployed, and it provides traceability for audits.

```yaml
release: fleet-2026.10.1
channel: stable
created: 2026-10-06
source_commit: 3f9a1c2            # placeholder
components:
  navigation_stack:
    version: 3.4.2
    image: ghcr.io/acme/nav@sha256:<digest>
  perception_stack:
    version: 2.9.0
    image: ghcr.io/acme/perception@sha256:<digest>
  motor_firmware:
    version: 2.1.0
    artifact: firmware/mc-2.1.0.bin
    sha256: <digest>
  interfaces_msgs:
    version: 5.2.0
  calibration_schema:
    version: 1.3.0
constraints:
  - "navigation_stack >=3.4,<4 requires motor_firmware >=2.0,<3"
  - "navigation_stack requires interfaces_msgs >=5,<6"
  - "motor_firmware requires hardware_rev in [C, D]"
rollout:
  rings:
    - { name: internal, percent: 100, scope: test-robots, soak_hours: 24 }
    - { name: canary,   percent: 2,   soak_hours: 48 }
    - { name: general,  percent: 100, soak_hours: 0 }
  abort_if:
    error_rate_gt: 0.02
    emergency_stop_rate_increase_gt: 0.5
    rollback_on_failed_boot: true
```

Values in angle brackets are placeholders. A manifest validator in CI should check that all constraints are satisfied, all digests exist in the registry, and signatures verify before the manifest is published.

---

### Quality Gates for Robotics Releases

| Gate | What it checks | Blocking |
| --- | --- | --- |
| Lint and commit-message check | Style, Conventional Commits compliance | Yes |
| Unit and component tests | Logic correctness | Yes |
| Static analysis and sanitizers | Memory errors, undefined behavior, coding-standard violations | Yes |
| Interface compatibility check | Message/service/API diff against the previous release; breaking change requires MAJOR bump | Yes |
| Simulation regression suite | Scenario outcomes (success rate, collisions, minimum clearance) against baselines | Yes |
| Performance and real-time budgets | Control-loop jitter, latency, CPU/memory budgets | Yes |
| Fault-injection suite | Sensor dropout, network faults, process crashes handled safely | Yes for safety-relevant releases |
| HIL tests | Real controllers and drivers with simulated plant | Yes |
| Security scans | Dependency vulnerabilities, secrets, container hardening | Yes (severity threshold) |
| License compliance | Allowed licenses; SBOM completeness | Yes |
| Firmware constraints | Binary size within flash, signature valid, bootloader compatibility | Yes |
| Safety evidence | Test reports, traceability matrix, review sign-off for certified functions | Per safety plan |
| Manual approval | Human sign-off for production promotion | Policy dependent |

**Interface compatibility checking** can be automated by extracting the public interface (message definitions, API headers, parameter schemas) from the previous and candidate versions, diffing them, classifying changes as breaking or non-breaking, and failing the pipeline if the required bump is larger than the declared bump.

---

### Deployment and Rollout Strategies

#### Over-the-Air Update Mechanics

**Over-the-air (OTA) update** means delivering and installing new software on deployed devices remotely. Robust OTA designs typically include:

- **A/B (dual-slot) partitions**: the new image is written to the inactive slot; the bootloader switches only after verification and falls back if the new slot fails to confirm health.
- **Signature verification** before applying an update, and secure boot where supported.
- **Atomicity**: an interrupted update (power loss) must never leave the robot unbootable.
- **Preconditions**: apply updates only when the robot is docked or idle, battery above a threshold, and no safety-critical task is active.
- **Delta updates** to reduce bandwidth on constrained links.
- **Health confirmation**: the new version must pass self-checks (sensors online, safety controller reachable) within a time limit, otherwise the system reverts.
- **Rollback protection vs. rollback ability**: security designs may use anti-rollback counters to prevent installing vulnerable old versions, which conflicts with the operational need to roll back a bad release. The policy must reconcile both (for example, by rolling back only to versions at or above a minimum security level).

Open-source and commercial OTA frameworks such as Mender, RAUC, SWUpdate, OSTree-based systems, and balena provide parts of this functionality; capabilities differ and should be verified against current documentation.

#### Staged Rollout

Rolling out in **rings** limits the **blast radius** (the number of robots exposed to a defect at any moment). A typical progression is internal test robots, then a small canary percentage, then broader percentages, then the full fleet, with a **soak time** at each ring.

If a defect causes a failure on a fraction $q$ of units during the observation window, the probability that a canary group of $n$ independent units exhibits at least one failure is:

$$P(\text{detect}) = 1 - (1-q)^n$$

Solving for the canary size needed to reach detection probability $P$:

$$n \ge \frac{\ln(1-P)}{\ln(1-q)}$$

**Example**: for a defect that affects $q = 0.05$ of units and a target detection probability $P = 0.95$:

$$n \ge \frac{\ln(0.05)}{\ln(0.95)} \approx 58.4$$

so about 59 robots are needed in the canary. Rarer defects require larger canaries or longer soak times; units are rarely fully independent, so this is an optimistic estimate [Inference: real fleets show correlated failures due to shared sites, hardware batches, and operating conditions].

#### Strategy Comparison

| Strategy | Mechanism | Robotics considerations |
| --- | --- | --- |
| Rolling / ring-based | Update subsets sequentially | Standard for fleets; combine with health gates |
| Canary | Small group first | Choose representative sites and hardware revisions |
| Blue-green | Two environments, switch traffic | Suited to cloud back ends, fleet management services |
| Feature flags / runtime parameters | Ship code disabled, enable remotely | Decouples deployment from release; flags need testing in both states |
| Shadow mode | New algorithm runs alongside the active one without controlling the robot | Evaluates perception or planning changes on real data safely |
| Scheduled maintenance window | Update during planned downtime | Common for production-line cells |

#### Rollback and Hotfix

- **Rollback** returns to the previous known-good manifest. It requires that persistent data (maps, databases, calibration, parameters) remain readable by the older version. The **expand/contract** pattern achieves this: first *expand* (add new fields or tables while still supporting the old), release, and only later *contract* (remove the old) once no supported version depends on it.
- **Hotfix flow**: branch from the affected release tag, apply the minimal fix, bump PATCH, run an abbreviated but still blocking gate set, release, then merge or cherry-pick the fix into `main`.
- **Fix-forward vs rollback**: rollback is faster when the previous version is safe; fix-forward is necessary when data migrations or hardware changes prevent reverting.

---

### Supply Chain Integrity and Provenance

| Concept | Definition | Practice |
| --- | --- | --- |
| Artifact signing | Cryptographic signature proving who published an artifact and that it has not been altered | Sign images and firmware; verify before deploy (e.g., Sigstore cosign, GPG, vendor secure-boot keys) |
| SBOM (software bill of materials) | Machine-readable inventory of components and dependencies in an artifact | Generate in SPDX or CycloneDX format at build time; store with the release |
| Provenance attestation | Signed statement describing how, where, and from what an artifact was built | Emit in-toto/SLSA-style attestations from the build system |
| SLSA | Supply-chain Levels for Software Artifacts, a framework with graded build-integrity levels (Build L1 to L3 in v1.0) | Use a hosted, isolated, non-forgeable build service to reach higher levels |
| Reproducible builds | Same source and environment yield bit-identical outputs | Pin toolchains and dependencies; strip timestamps; verify by rebuilding |
| Dependency pinning | Lock files and vendored or mirrored dependencies | Prevent unexpected upstream changes and dependency confusion |
| Protected branches and tags | Restrict who can create release tags; require review | Prevent unauthorized releases |
| Secret handling | Short-lived credentials via OIDC; keys in HSM or managed key services | Avoid long-lived signing keys in CI variables |

---

### Changelogs, Release Notes, and Deprecation

- **Changelog** (following the Keep a Changelog convention) groups changes under headings such as Added, Changed, Deprecated, Removed, Fixed, and Security, per version and date.
- Generate changelogs from Conventional Commits (git-cliff, semantic-release, release-please) and have humans curate the release notes for operators.
- Provide **migration notes** for every breaking change: what changed, why, how to update configs, messages, and data.
- Adopt a **deprecation policy**: a feature is marked deprecated in a MINOR release with a runtime warning, supported for a defined number of releases or months, and removed only in a MAJOR release.
- Operators need *operational* notes too: required firmware versions, expected downtime during update, and rollback instructions.

```text
## [1.5.0] - 2026-10-06
### Added
- Keepout zone support in the navigation stack (nav).
### Fixed
- Encoder counter wraparound in the motor driver (driver).
### Deprecated
- Parameter `max_speed`; use `speed_limit.linear` (removal planned in 2.0.0).
```

---

### Metrics and Observability of the Release Process

| Metric | Definition | Robotics adaptation |
| --- | --- | --- |
| Deployment frequency | How often releases reach production | Releases per month per fleet ring |
| Lead time for changes | Commit to running in production | Commit to fleet-wide adoption (includes soak times and robot availability) |
| Change failure rate | Fraction of releases causing incidents or rollbacks | Rollbacks or hotfixes per release |
| Time to restore | Time to recover from a failed release | Time from detection to rollback completion across affected robots |
| OTA success rate | Fraction of robots updated without intervention | Track by hardware revision and site |
| Version skew | Number of distinct versions running concurrently | Informs compatibility testing scope |
| Safety-relevant signals | E-stop frequency, protective-stop rate, task failure rate | Used as automatic abort conditions per ring |

The first four are widely used delivery-performance metrics (often called the DORA metrics); their interpretation for physical fleets is an adaptation.

---

### Common Pitfalls and Best Practices

**Pitfalls**

- **Rebuilding per environment**: test results no longer apply to what ships.
- **Mutable tags in production**: `latest` or reused tags lead to irreproducible deployments.
- **Hand-edited versions**: version strings drift from tags and from each other (`package.xml`, firmware header, container tag).
- **Ignoring non-code interfaces**: renaming a parameter or changing message semantics without a MAJOR bump.
- **Shallow clones in CI**: `git describe` returns wrong or empty results because tags are missing.
- **Version skew blindness**: testing only the latest-to-latest combination while the fleet runs mixed versions.
- **Irreversible data migrations**: rollback becomes impossible once new-format data is written.
- **Updating robots mid-task**: no preconditions on robot state during OTA.
- **Gates that are advisory only**: failing HIL or fault-injection results do not block promotion.
- **Long-lived signing keys in CI secrets**: a single leak compromises the fleet.
- **No fleet visibility**: inability to query which robot runs which version.

**Best Practices**

- Derive versions from history (Conventional Commits and tags) and embed them in every artifact and in runtime telemetry.
- Treat the **interface** (messages, parameters, protocols, data formats) as the versioned contract and automate compatibility diffs.
- Keep one **release manifest** per system release with constraints and digests; verify it in CI.
- Test **upgrade and downgrade paths**, and mixed-version operation, not only fresh installs.
- Gate promotion on simulation, HIL, and fault-injection results, and on live health signals in each ring.
- Make every release **signed, attested, and traceable** to source commit, build, and test evidence.
- Keep rollout rings representative of hardware revisions, sites, and workloads.
- Rehearse rollback regularly so it is a routine, not an emergency, procedure.
- Document policy decisions explicitly: pre-1.0 behavior, deprecation windows, supported release lines, backport rules.

---

**Conclusion**

Release pipelines and versioning automation turn software delivery for robotic systems into a repeatable, auditable process: versions are computed from history, artifacts are built once and verified against automated gates, releases are signed and described by manifests, and rollouts proceed through rings with health-based abort conditions and rollback. In robotics the discipline extends beyond code to interfaces, firmware, data schemas, and hardware compatibility, and it must account for physical risk, mixed-version fleets, and constrained update conditions.

**Related Topics**

- Conventional Commits, changelog generation, and release automation tools
- Monorepo versus polyrepo release strategies and dependency graphs
- OTA update frameworks, A/B partitioning, and secure boot
- Container image management, multi-architecture builds, and registries
- Software supply chain security: SBOM, SLSA, signing, and attestations
- Reproducible and hermetic builds
- Hardware-in-the-loop and simulation gates in CI
- Feature flags and shadow-mode deployment
- Fleet management, telemetry, and observability
- Database and data-schema migrations (expand/contract)
- Interface compatibility checking for ROS messages and APIs
- Release management for safety-certified software