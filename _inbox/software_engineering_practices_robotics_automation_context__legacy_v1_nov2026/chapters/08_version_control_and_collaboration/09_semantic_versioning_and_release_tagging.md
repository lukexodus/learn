## Semantic Versioning and Release Tagging


Semantic Versioning (SemVer) is a formal convention for assigning version numbers so that the number itself communicates the nature of a change. Release tagging is the Git mechanism that permanently marks a specific commit as a released version. Together they form the backbone of reproducible builds, dependency management, and coordinated releases. In robotics and automation software (firmware, ROS packages, motion-control libraries, PLC gateway services, fleet-management APIs), a wrong version bump can cause a robot arm to receive an incompatible message schema or a deployed controller to silently pick up a breaking change. Disciplined versioning is therefore a safety and reliability concern, not only a bookkeeping one.

### 1. Semantic Versioning Fundamentals

#### 1.1 Version Format

A SemVer version has the form:

$$\text{MAJOR}.\text{MINOR}.\text{PATCH}[-\text{PRERELEASE}][+\text{BUILD}]$$

| Component | Increment when | Reset rule |
| --- | --- | --- |
| MAJOR | Incompatible (breaking) public API changes | MINOR and PATCH reset to 0 |
| MINOR | Backward-compatible functionality is added | PATCH resets to 0 |
| PATCH | Backward-compatible bug fixes | None |
| PRERELEASE | Optional; marks an unstable version (`-alpha.1`, `-rc.2`) | n/a |
| BUILD | Optional; build metadata (`+20260929.sha.a1b2c3d`), ignored for precedence | n/a |

**Key Points**

- Each numeric identifier is a non-negative integer with **no leading zeros** (`1.02.0` is invalid).
- Once a version is released, its contents must never be modified; any change requires a new version.
- Version `0.y.z` is for initial development; anything may change at any time and the public API should not be considered stable.
- Version `1.0.0` defines the first stable public API.
- Build metadata does **not** affect version precedence (`1.0.0+a` and `1.0.0+b` have equal precedence).

#### 1.2 Defining the "Public API"

SemVer only has meaning relative to a declared public API. In robotics and automation projects the public API is often broader than function signatures:

- Exported library functions, classes, and types
- ROS topic names, message/service/action definitions, and parameter names
- REST/gRPC/MQTT endpoints and payload schemas
- Configuration file formats and CLI flags
- Firmware binary protocols (CAN frames, Modbus register maps, serial commands)
- Calibration file formats and units

**Example: classifying changes for a robot-control library**

| Change | Bump |
| --- | --- |
| Rename `move_to(x, y)` to `move_to_pose(pose)` and remove the old function | MAJOR |
| Change a message field from `float32 speed_mps` to `float32 speed_mmps` (unit change) | MAJOR |
| Add optional parameter `timeout_s` with a default value | MINOR |
| Add a new service `/gripper/calibrate` | MINOR |
| Fix an off-by-one error in trajectory interpolation | PATCH |
| Deprecate (but keep working) `set_speed()` | MINOR |
| Internal refactor with no observable behavior change | PATCH (or no release) |

**Note:** A silent unit change is a breaking change even if the type signature is identical. Treat semantics, not just syntax, as part of the contract.

#### 1.3 Precedence Rules

Versions are compared left to right by MAJOR, then MINOR, then PATCH numerically. A version with a pre-release identifier has **lower** precedence than the same version without it.

$$1.0.0\text{-alpha} < 1.0.0\text{-alpha.1} < 1.0.0\text{-alpha.beta} < 1.0.0\text{-beta} < 1.0.0\text{-beta.2} < 1.0.0\text{-beta.11} < 1.0.0\text{-rc.1} < 1.0.0$$

Pre-release comparison rules:

1. Identifiers are compared dot-separated, left to right.
2. Numeric identifiers are compared numerically.
3. Alphanumeric identifiers are compared lexically in ASCII order.
4. Numeric identifiers always have lower precedence than alphanumeric identifiers.
5. A larger set of fields has higher precedence if all preceding fields are equal.

#### 1.4 Validating a Version with the Official Regular Expression

The SemVer specification provides a canonical regex. Example in Python:

```python
import re

SEMVER_RE = re.compile(
    r"^(?P<major>0|[1-9]\d*)\."
    r"(?P<minor>0|[1-9]\d*)\."
    r"(?P<patch>0|[1-9]\d*)"
    r"(?:-(?P<prerelease>(?:0|[1-9]\d*|\d*[a-zA-Z-][0-9a-zA-Z-]*)"
    r"(?:\.(?:0|[1-9]\d*|\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?"
    r"(?:\+(?P<buildmetadata>[0-9a-zA-Z-]+(?:\.[0-9a-zA-Z-]+)*))?$"
)

def parse(version: str) -> dict:
    m = SEMVER_RE.match(version)
    if not m:
        raise ValueError(f"Invalid SemVer string: {version!r}")
    return m.groupdict()

print(parse("2.4.1-rc.1+build.5"))
```

**Output**

```text
{'major': '2', 'minor': '4', 'patch': '1', 'prerelease': 'rc.1', 'buildmetadata': 'build.5'}
```

### 2. Decision Flow for Choosing a Bump

```mermaid
flowchart TD
    A[Set of changes since last release] --> B{Any breaking change to public API or wire contract?}
    B -- Yes --> M[Bump MAJOR, reset MINOR and PATCH to 0]
    B -- No --> C{New backward-compatible functionality or deprecation?}
    C -- Yes --> N[Bump MINOR, reset PATCH to 0]
    C -- No --> D{Backward-compatible bug fix only?}
    D -- Yes --> P[Bump PATCH]
    D -- No --> E[No release needed]
    M --> F[Create annotated tag vX.Y.Z]
    N --> F
    P --> F
```

When multiple change types are present, the **highest-severity** change determines the bump.

### 3. Git Tags for Releases

#### 3.1 Lightweight vs. Annotated Tags

| Property | Lightweight | Annotated |
| --- | --- | --- |
| Object type | Pointer to a commit (no tag object) | Full Git object |
| Stores tagger, date, message | No | Yes |
| Can be GPG/SSH signed | No | Yes |
| Appears in `git describe` by default | No (needs `--tags`) | Yes |
| Recommended for releases | No | **Yes** |

**Key Points**

- Use **annotated** tags for releases: they carry authorship, timestamps, and a message, and can be cryptographically signed.
- Use a consistent prefix, conventionally `v` (for example `v1.4.2`), so tags are easy to filter and glob.
- Tags are **not** pushed by default; `git push` does not transfer them.

#### 3.2 Core Commands

```bash
# Create an annotated tag on the current commit
git tag -a v1.4.0 -m "Release 1.4.0: add gripper calibration service"

# Tag a specific earlier commit
git tag -a v1.3.1 9fceb02 -m "Release 1.3.1: fix trajectory interpolation"

# Create a signed tag (GPG or SSH signing configured)
git tag -s v1.4.0 -m "Release 1.4.0"

# List tags (with version-aware sorting)
git tag --list 'v*' --sort=-version:refname

# Show tag details and the commit it points to
git show v1.4.0

# Verify a signed tag
git tag -v v1.4.0

# Push a single tag
git push origin v1.4.0

# Push all tags (use with care)
git push origin --tags

# Delete a tag locally and on the remote
git tag -d v1.4.0
git push origin --delete v1.4.0
```

**Note:** `--sort=-version:refname` sorts by version numbers rather than lexicographically, so `v1.10.0` correctly follows `v1.9.0`.

**Note:** Configure `git config --global tag.sort version:refname` (and optionally `versionsort.suffix -rc`) so that pre-release tags sort before their final release in listings.

#### 3.3 Pre-release Tags

```bash
git tag -a v2.0.0-alpha.1 -m "Pre-release: new motion planner API (alpha 1)"
git tag -a v2.0.0-rc.1    -m "Release candidate 1 for 2.0.0"
git tag -a v2.0.0         -m "Release 2.0.0"
```

#### 3.4 Never Move a Published Tag

A tag that has been pushed and consumed (by CI, package registries, downstream robots) should be treated as **immutable**. Re-pointing a tag causes different consumers to hold different code under the same version. If a released version is defective, publish a new PATCH release instead, and yank or deprecate the defective one in the package registry where supported.

### 4. Inspecting Versions from Git

`git describe` derives a human-readable version from the nearest reachable annotated tag:

```bash
git describe --tags --long --dirty
```

**Output**

```text
v1.4.0-7-g3a9c2e1-dirty
```

Interpretation:

| Segment | Meaning |
| --- | --- |
| `v1.4.0` | Nearest reachable tag |
| `7` | Commits made since that tag |
| `g3a9c2e1` | `g` prefix plus abbreviated commit hash |
| `dirty` | Working tree has uncommitted changes |

This is useful for embedding traceable build identifiers into firmware or robot software so a field technician can identify exactly which commit a deployed unit is running. Convert it to a SemVer-compatible string for development builds, for example `1.4.0+7.g3a9c2e1` (build metadata).

### 5. Release Workflow

#### 5.1 Branching Context

Common branching approaches that interact with release tagging (behavior and naming vary by team convention):

- **Trunk-based with release tags:** tags are cut directly from `main`; hotfixes are new commits on `main` or a short-lived release branch.
- **Release branches:** `release/1.4.x` branches receive only patch fixes; tags `v1.4.1`, `v1.4.2` are cut from that branch.
- **Git Flow style:** `develop` accumulates work; `release/*` stabilizes; `main` receives merges that are tagged.

```mermaid
gitGraph
    commit id: "feat: gripper API"
    commit id: "fix: interpolation"
    branch release/1.4.x
    checkout release/1.4.x
    commit id: "bump 1.4.0" tag: "v1.4.0"
    checkout main
    commit id: "feat: new planner"
    checkout release/1.4.x
    commit id: "fix: safety limit" tag: "v1.4.1"
    checkout main
    merge release/1.4.x
    commit id: "bump 2.0.0" tag: "v2.0.0"
```

#### 5.2 Step-by-Step Release Procedure

1. Ensure CI is green on the target commit (tests, linting, simulation/hardware-in-the-loop suites where applicable).
2. Determine the next version from the changes since the previous tag.
3. Update version declarations (`package.json`, `pyproject.toml`, `package.xml`, `CMakeLists.txt`, firmware headers) and the changelog.
4. Commit the version bump (for example `chore(release): 1.4.0`).
5. Create an annotated (preferably signed) tag on that commit.
6. Push the commit and the tag.
7. Let CI build artifacts from the tag and publish them (registry, container image, firmware bundle).
8. Publish release notes.

#### 5.3 Scripted Release Helper

A minimal Bash helper that validates the version, ensures a clean tree, and creates the tag:

```bash
#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: release.sh <MAJOR.MINOR.PATCH[-pre]>}"
SEMVER_RE='^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$'

if [[ ! "$VERSION" =~ $SEMVER_RE ]]; then
  echo "Error: '$VERSION' is not a valid SemVer string" >&2
  exit 1
fi

TAG="v${VERSION}"

if [[ -n "$(git status --porcelain)" ]]; then
  echo "Error: working tree is not clean" >&2
  exit 1
fi

if git rev-parse -q --verify "refs/tags/${TAG}" >/dev/null; then
  echo "Error: tag ${TAG} already exists" >&2
  exit 1
fi

git tag -a "${TAG}" -m "Release ${VERSION}"
git push origin "${TAG}"
echo "Created and pushed ${TAG}"
```

**Example**

```bash
./release.sh 1.4.0
```

**Output**

```text
Created and pushed v1.4.0
```

### 6. Automating Version Bumps with Conventional Commits

The **Conventional Commits** specification structures commit messages as `type(scope): description`, which allows tooling to infer the SemVer bump automatically.

| Commit message | Inferred bump |
| --- | --- |
| `fix(planner): correct joint limit clamp` | PATCH |
| `feat(gripper): add calibration service` | MINOR |
| `feat(api)!: replace pose message format` | MAJOR |
| Footer `BREAKING CHANGE: pose units are now millimetres` | MAJOR |
| `docs:`, `chore:`, `test:`, `refactor:` | Typically no release |

**Example: a commit history and resulting bump**

```text
fix(nav): handle empty waypoint list
feat(arm): add torque-limit parameter
docs: update setup guide
```

The highest-severity commit is `feat`, so the next release from `1.3.2` is `1.4.0`.

#### 6.1 Tooling Options

| Tool | Ecosystem | Notes |
| --- | --- | --- |
| `semantic-release` | Node/any via plugins | Fully automated: analyzes commits, tags, publishes |
| `release-please` | Multi-language | Opens a release pull request that maintainers merge |
| `standard-version` / `commit-and-tag-version` | Node | Local bump, changelog, and tag |
| `bump-my-version` | Python | Configurable file-based version bumping |
| `git-cliff` | Any | Changelog generation from conventional commits |
| `catkin_prepare_release` / `bloom` | ROS 1/ROS 2 | Bumps `package.xml` and tags for ROS release infrastructure |

#### 6.2 Example: `semantic-release` Configuration

```json
{
  "branches": ["main", { "name": "next", "prerelease": "rc" }],
  "plugins": [
    "@semantic-release/commit-analyzer",
    "@semantic-release/release-notes-generator",
    "@semantic-release/changelog",
    "@semantic-release/npm",
    ["@semantic-release/git", {
      "assets": ["package.json", "CHANGELOG.md"],
      "message": "chore(release): ${nextRelease.version} [skip ci]"
    }],
    "@semantic-release/github"
  ]
}
```

Behavior details (branch handling, plugin ordering, prerelease channel naming) may vary by plugin version; consult the documentation for the version in use.

### 7. CI/CD Integration

#### 7.1 Triggering a Pipeline on Tags

Example GitHub Actions workflow that builds and publishes artifacts when a SemVer tag is pushed:

```yaml
name: release

on:
  push:
    tags:
      - "v[0-9]+.[0-9]+.[0-9]+"
      - "v[0-9]+.[0-9]+.[0-9]+-*"

permissions:
  contents: write

jobs:
  build-and-release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0   # required so git describe and tags are available

      - name: Extract version from tag
        id: ver
        run: echo "version=${GITHUB_REF_NAME#v}" >> "$GITHUB_OUTPUT"

      - name: Verify tag matches project version
        run: |
          FILE_VERSION=$(python -c "import tomllib;print(tomllib.load(open('pyproject.toml','rb'))['project']['version'])")
          test "$FILE_VERSION" = "${{ steps.ver.outputs.version }}" \
|| { echo "Tag/version mismatch"; exit 1; }

      - name: Run tests
        run: make test

      - name: Build artifacts
        run: make package VERSION=${{ steps.ver.outputs.version }}

      - name: Create GitHub Release
        uses: softprops/action-gh-release@v2
        with:
          files: dist/*
          prerelease: ${{ contains(steps.ver.outputs.version, '-') }}
          generate_release_notes: true
```

**Key Points**

- Fetch full history and tags (`fetch-depth: 0`) or `git describe` will fail or give misleading output.
- A tag/file-version consistency check prevents releasing artifacts whose embedded version differs from the tag.
- Pre-release detection can be derived from the presence of a hyphen in the version.

#### 7.2 Container and Firmware Image Tagging

For Docker images, publish multiple tags so consumers can choose a stability level:

```bash
docker tag robot-controller:build ghcr.io/org/robot-controller:1.4.0
docker tag robot-controller:build ghcr.io/org/robot-controller:1.4
docker tag robot-controller:build ghcr.io/org/robot-controller:1
```

Floating tags (`1.4`, `1`) move as new releases ship. Deployments to physical robots should generally pin the **exact** version (`1.4.0`) or, for stronger reproducibility, an image digest (`@sha256:...`), because floating tags can change what runs on a machine between restarts.

### 8. Dependency Version Constraints

SemVer enables range-based dependency declarations. Common operators (syntax differs between ecosystems):

| Constraint | npm meaning | Resolved range |
| --- | --- | --- |
| `^1.4.2` | Compatible with 1.4.2 | `>=1.4.2 <2.0.0` |
| `~1.4.2` | Patch-level changes | `>=1.4.2 <1.5.0` |
| `1.4.2` | Exact | `1.4.2` only |
| `>=1.4.0 <2.0.0` | Explicit range | As written |

**Note:** For `0.y.z` versions, npm's caret treats the leftmost non-zero component as the breaking boundary, so `^0.4.2` means `>=0.4.2 <0.5.0`.

**Key Points**

- Commit **lockfiles** (`package-lock.json`, `poetry.lock`, `Cargo.lock`, `pnpm-lock.yaml`) for applications and deployed services so builds resolve identical dependency versions.
- For libraries, declare ranges (not exact pins) so downstream consumers can resolve compatible versions.
- For safety-relevant robotics deployments, pin exact versions and review every upgrade through testing in simulation before rollout.
- Ecosystems differ: Python's PEP 440 uses different pre-release spellings (`1.0.0rc1`), and ROS uses `package.xml` versions. Map between schemes deliberately.

### 9. Changelogs and Release Notes

The **Keep a Changelog** convention groups entries per version under standard categories: Added, Changed, Deprecated, Removed, Fixed, Security.

```markdown
## [1.4.0] - 2026-09-29

### Added
- `/gripper/calibrate` service for on-demand gripper calibration.

### Fixed
- Off-by-one error in trajectory interpolation near final waypoint.

### Deprecated
- `set_speed()`; use `set_velocity_limit()` instead. Removal planned for 2.0.0.

[1.4.0]: https://example.com/compare/v1.3.2...v1.4.0
```

**Key Points**

- Write entries for humans, not as raw commit dumps.
- Always call out breaking changes prominently with migration steps.
- Link each version to the tag comparison so reviewers can inspect the exact diff.

### 10. Deprecation Policy

A responsible deprecation cycle under SemVer:

1. Release a MINOR version that marks the feature deprecated, emits a warning, and documents the replacement.
2. Keep the deprecated feature functional for at least one full MINOR cycle (team policy decides duration).
3. Remove it only in the next MAJOR release.

```python
import warnings

def set_speed(value):
    warnings.warn(
        "set_speed() is deprecated and will be removed in 2.0.0; "
        "use set_velocity_limit() instead.",
        DeprecationWarning,
        stacklevel=2,
    )
    return set_velocity_limit(value)
```

### 11. Versioning Beyond a Single Package

#### 11.1 Monorepos

Monorepos containing multiple packages can use either:

- **Fixed (locked) versioning:** all packages share one version, simplifying reasoning but causing version bumps for unchanged packages.
- **Independent versioning:** each package has its own version and tag, typically namespaced: `planner@2.1.0` or `pkg-planner/v2.1.0`.

Tools such as Lerna, Changesets, Nx release, and release-please (manifest mode) support these strategies; feature sets vary by tool version.

```bash
# Namespaced tags in a monorepo
git tag -a planner/v2.1.0 -m "planner 2.1.0"
git tag -a firmware/v0.9.3 -m "firmware 0.9.3"
git tag --list 'planner/v*' --sort=-version:refname
```

#### 11.2 Firmware and Hardware Coupling

Robotics firmware often couples to hardware revisions. SemVer alone does not express hardware compatibility, so combine it with explicit compatibility metadata:

- A compatibility matrix (firmware version vs. controller board revision vs. host software version).
- A handshake in the protocol that exchanges protocol version numbers at connection time and refuses incompatible peers.
- Build metadata or separate manifest fields for hardware revision rather than overloading the version number.

```yaml
# compatibility.yaml
firmware: 2.3.1
requires:
  host_software: ">=1.4.0 <2.0.0"
  board_revision: ["C", "D"]
  protocol_version: 5
```

#### 11.3 Alternatives

SemVer is not universal. Calendar Versioning (CalVer, for example `2026.09.1`) suits products released on a schedule where API compatibility is not the main signal. Some projects combine them, using SemVer for libraries and CalVer for platform releases. Choose one scheme per artifact and document it.

### 12. Common Pitfalls and Best Practices

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unannounced breaking changes in MINOR/PATCH | Downstream systems fail unexpectedly | Automated API/schema diff checks in CI |
| Moving or deleting published tags | Divergent code under one version | Treat tags as immutable; protect tag patterns in repository settings |
| Forgetting to push tags | CI never triggers; release not reproducible | Push tag explicitly; verify with `git ls-remote --tags origin` |
| Tag and file version mismatch | Artifacts report wrong version | CI consistency check (see section 7.1) |
| Lightweight tags for releases | Missing metadata, no signing | Standardize on annotated or signed tags |
| Staying on `0.x` indefinitely | Consumers cannot rely on stability | Release `1.0.0` once the API is in real use |
| Ignoring semantic changes (units, timing, coordinate frames) | Physically unsafe behavior despite compatible signatures | Treat semantics as part of the public API; bump MAJOR |
| Floating container tags on deployed robots | Unintended upgrades on restart | Pin exact versions or digests |

**Best Practices Checklist**

- Declare the public API explicitly in documentation.
- Automate version determination and tagging from Conventional Commits where the team can enforce commit discipline.
- Sign release tags and protect tag namespaces (`v*`) with repository rules so only authorized maintainers create them.
- Run API and message-schema compatibility checks in CI before allowing a MINOR or PATCH release.
- Attach build artifacts and checksums to each release.
- Record the exact version in every deployed artifact and expose it at runtime (for example a `--version` flag, a ROS parameter, or a diagnostics topic).

### 13. Worked Example: End-to-End Release

**Scenario:** A robot-arm control library is at `1.3.2`. Three changes have merged.

```text
fix(kinematics): correct wrist joint offset
feat(safety): add configurable torque cutoff
feat(api)!: rename Pose.yaw to Pose.heading
```

**Step 1 – Determine the bump.** The last commit contains a breaking change (`!`), so the bump is MAJOR: `1.3.2` becomes `2.0.0`.

**Step 2 – Prepare the release.**

```bash
git switch main && git pull --ff-only
# update version in pyproject.toml to 2.0.0 and update CHANGELOG.md
git add pyproject.toml CHANGELOG.md
git commit -m "chore(release): 2.0.0"
```

**Step 3 – Tag and push.**

```bash
git tag -a v2.0.0 -m "Release 2.0.0

BREAKING: Pose.yaw renamed to Pose.heading. See migration guide."
git push origin main
git push origin v2.0.0
```

**Step 4 – Verify.**

```bash
git ls-remote --tags origin 'v2.*'
git describe --tags
```

**Output**

```text
c0ffee1234...	refs/tags/v2.0.0
c0ffee1234...	refs/tags/v2.0.0^{}
v2.0.0
```

The peeled entry (`^{}`) shows the commit the annotated tag object points to.

**Conclusion**

Semantic Versioning turns a version number into a contract: MAJOR signals breakage, MINOR signals compatible additions, and PATCH signals compatible fixes. Annotated, signed, immutable Git tags anchor that contract to an exact commit. When combined with Conventional Commits, automated CI pipelines, lockfiles, and explicit compatibility metadata, this practice yields reproducible, auditable, and safe releases, which matters most where software drives physical machinery.

**Related Topics**

- Conventional Commits and commit message linting
- Changelog generation and release notes automation
- Signed commits and tags (GPG and SSH signing)
- Branching strategies: trunk-based development, Git Flow, release branches
- Calendar Versioning (CalVer) and hybrid schemes
- Package registries: publishing, yanking, and deprecating versions
- ROS release tooling (`bloom`, `catkin_prepare_release`)
- API and message-schema compatibility testing (breaking-change detection)
- Over-the-air (OTA) firmware update versioning and rollback strategies
- Software Bill of Materials (SBOM) and supply-chain provenance