## Library Management and Versioning


### Overview

A **PLC library** is a managed collection of reusable programming assets that are developed once and applied across many projects, machines, and sites. Typical assets include function blocks (FBs), functions (FCs), Add-On Instructions (AOIs), user-defined data types (UDTs or structures), enumerations, HMI faceplates and graphics objects, alarm templates, and documentation templates. **Library management** is the set of practices for designing, storing, releasing, distributing, and retiring those assets. **Versioning** is the practice of assigning identifiers to each released state of a library so that every project can state exactly which revision it uses and what changed between revisions.

Library management in PLC projects differs from ordinary software package management in several ways:

- The deliverable runs on **physical machinery**, so an unintended library change can alter machine behavior across an entire plant.
- Engineering tools implement libraries differently: some use **referenced (linked) libraries** with version resolution, others use **imported (copied) code** such as AOIs or copied blocks that become part of each project.
- Library files are frequently **proprietary or binary**, which limits diffing, merging, and automated dependency resolution.
- Updating a library in a project usually requires a **controller download**, and in some platforms a **restart or mode change**, so upgrades have operational cost.
- Installations are **long-lived** and often cannot be upgraded together, so several library versions must coexist across the fleet for years.
- Libraries often couple to **HMI/SCADA objects, alarm configurations, and data types** that must be versioned together with the logic.
- Regulated and safety-related systems require **documented, validated, and traceable** library releases.

**Key Points**

- A library is a product with consumers. It needs an owner, a published interface, a release process, release notes, and a support policy.
- Every project must record the **exact library versions** it contains. "Latest" is not a version.
- Change the **interface** (parameters, data type layout, behavior contract) only with a MAJOR version increment and documented migration steps.
- Linked and copied libraries behave very differently. Know which model your platform uses, because it determines how fixes propagate.
- Test libraries in isolation and against reference projects before release, and keep the test evidence with the release.
- Library management complements version control, code review, static analysis, and change management. It does not replace them.
- Library file formats, reference behavior, version-resolution rules, and upgrade mechanisms vary by vendor, platform, and software version. Verify against your platform documentation and test the upgrade path on a non-production controller.

### Terminology

| Term | Definition |
| --- | --- |
| Library | A packaged set of reusable programming and configuration assets |
| Asset / library element | One reusable item in a library (an FB, AOI, UDT, faceplate) |
| Consumer / project | A project that uses library elements |
| Interface / contract | The inputs, outputs, parameters, data layout, and documented behavior callers depend on |
| Release | A tested, approved, immutable version of a library made available to consumers |
| Version | An identifier for a release, commonly following a MAJOR.MINOR.PATCH scheme |
| Semantic versioning | A scheme where the version number communicates the type of change |
| Linked (referenced) library | Library content kept outside the project and referenced by name and version |
| Embedded (copied/imported) library | Library content copied into the project, becoming part of its code |
| Dependency | A library or component that another library or project requires |
| Dependency graph | The network of dependencies among libraries |
| Compatibility | Whether a consumer continues to work with a newer library release |
| Breaking change | A change that can cause existing consumers to fail or behave differently |
| Deprecation | Marking an element as scheduled for removal while still supported |
| Migration | The steps needed to move a consumer from one library version to another |
| Baseline | An approved, frozen set of library versions used as a reference |
| Library manifest | A document listing library contents, versions, dependencies, and checksums |
| Repository | The storage location that holds released libraries |
| Lockfile / bill of materials | A record of the exact versions used by a project |

### Why Library Management Matters

| Concern | Without management | With management |
| --- | --- | --- |
| Consistency | Each project has its own slightly different motor block | One tested motor block used everywhere |
| Defect fixes | A fix must be re-applied by hand in every project | A fix is released once and adopted deliberately |
| Traceability | Nobody knows which block version runs on which machine | Each project states exact versions |
| Upgrades | Silent behavior changes appear after a download | Planned upgrades with notes, tests, and rollback |
| Productivity | Engineers rewrite common logic | Engineers assemble proven components |
| Quality | Quality depends on the individual | Tested, reviewed, standardized behavior |
| Audits and validation | Evidence is reconstructed after the fact | Library release evidence is stored with the version |
| Multi-site support | Sites diverge | Sites share a common base with controlled differences |

### Library Models: Linked Versus Embedded

The most important platform characteristic is how library content reaches a project.

| Aspect | Linked / referenced library | Embedded / copied library |
| --- | --- | --- |
| Where code lives | In a library file or repository, referenced by the project | Copied into the project |
| Version identity | Library name plus version recorded in the project reference | Version recorded only if the asset carries a version tag or revision field |
| How a fix propagates | Update the reference to a new version | Re-import the asset into each project |
| Local modification | Usually blocked or discouraged | Easy, and therefore risky |
| Drift risk | Lower (reference points to a defined version) | Higher (copies diverge silently) |
| Typical examples | Library-reference mechanisms in some IEC 61131-3 environments | AOIs and imported blocks in some vendor environments |
| Offline reuse | Requires the library to be available at build time | Self-contained once imported |

```mermaid
flowchart TD
    A["Library released (v1.2.0)"] --> B{"Platform library model?"}
    B -->|"Linked / referenced"| C["Project stores reference: Library X v1.2.0"]
    C --> D["Upgrade = change reference, rebuild, test, download"]
    B -->|"Embedded / copied"| E["Asset copied into project"]
    E --> F["Version held only in asset revision metadata"]
    F --> G["Upgrade = re-import asset, resolve differences, test, download"]
    E --> H["Risk: local edits make the copy diverge from the library"]
```

**Practical consequence.** With an embedded model, versioning discipline must be supplied by the team. Put a version identifier and revision history inside the asset itself (for example in a description field, a revision property, or a version constant exposed on the block) so that the version can be read from the project, not only from external records. Capabilities for revision metadata differ by platform.

### Library Design Principles

A library is only manageable if its elements are well designed.

| Principle | Description |
| --- | --- |
| Single responsibility | Each element does one job (control a valve, scale an analog input) |
| Stable, minimal interface | Expose only what consumers need; every exposed item is a future compatibility obligation |
| Explicit contract | Document preconditions, postconditions, assumptions, and fault behavior |
| Safe defaults | Unconnected inputs and default parameters leave the element in a safe state |
| Self-protection | Validate parameters and report configuration errors visibly |
| No hidden dependencies | Avoid reading or writing global or program-scoped data directly; pass data through the interface |
| Configuration through data | Express variation through parameters and configuration structures, not through copied and modified code |
| Layering | Higher-level equipment blocks build on lower-level base blocks, with no upward or circular dependencies |
| Consistent naming and structure | Follow the project naming and commenting standards |
| Testability | Behavior can be exercised in simulation without hardware |
| Portability awareness | Isolate platform-specific code so that it can be replaced when needed |

#### Layering

```mermaid
flowchart TB
    A["Application layer: line and machine programs"] --> B["Equipment layer: pump, valve, conveyor, PID loop blocks"]
    B --> C["Base layer: analog input, scaling, timers, edge detection, alarm primitives"]
    C --> D["Platform layer: vendor-specific instructions and system data access"]
```

Rules for layering:

1. A layer depends only on layers below it.
2. The base layer has no dependency on equipment or application code.
3. Isolating platform-specific calls in one layer limits the cost of platform changes.
4. **Circular dependencies** (library A needs B, B needs A) make independent versioning impossible. Detect and remove them.

### Versioning Schemes

#### Semantic Versioning

Semantic versioning communicates the impact of a change through a three-part identifier:

$$\text{MAJOR}.\text{MINOR}.\text{PATCH}$$

| Segment | Increment when | Consumer impact |
| --- | --- | --- |
| MAJOR | Incompatible change to the interface or behavior contract | Consumers must be modified and retested |
| MINOR | New backward-compatible functionality | Consumers can adopt without modification |
| PATCH | Backward-compatible defect fix with no new functionality | Consumers can adopt, with regression testing |

An optional pre-release label (for example `2.0.0-rc.1`) marks a release candidate that has not completed validation. Never deploy a pre-release label to production equipment.

#### What Counts as a Breaking Change in a PLC Library

Breaking changes in PLC libraries are broader than signature changes, because behavior on physical equipment matters.

| Change | Breaking? | Reason |
| --- | --- | --- |
| Remove or rename an input, output, or member | Yes | Callers fail to compile or lose connections |
| Change a parameter or member data type | Yes | Type mismatch; data layout change |
| Reorder or resize members of a UDT used in communications or retained memory | Yes | Memory layout and retained values change; external readers break |
| Change the meaning of an existing input or output | Yes | Silent behavior change |
| Change default values of parameters | Usually yes | Existing callers rely on the old default |
| Change output behavior on fault or restart | Yes | Safety and process behavior change |
| Change scan-time behavior materially | Possibly | Timing assumptions in callers or tasks |
| Add a new optional input with a safe default that preserves old behavior | No (MINOR) | Existing callers unchanged |
| Add a new output | Usually no (MINOR), but may break data mapping or HMI binding conventions | Verify consumers |
| Fix a defect that existing callers worked around | Possibly | Workaround may now misbehave |
| Internal refactoring with identical behavior | No (PATCH) | Verified by regression tests |
| Change to alarm text, tag descriptions, or comments only | No (PATCH) | No logic change (but may affect documentation or HMI imports) |

When in doubt, treat the change as MAJOR or MINOR and test, rather than classify it as PATCH.

#### Version Identity Inside the Asset

Expose the version where it can be read at runtime or online, so that verification does not rely on external paperwork.

**Example**

```iecst
FUNCTION_BLOCK FB_Valve2Pos
VAR_OUTPUT
    o_Version_Major : UINT := 1;   // Library element version, readable online
    o_Version_Minor : UINT := 2;
    o_Version_Patch : UINT := 0;
    // ... functional outputs ...
END_VAR

(*==============================================================================
 BLOCK     : FB_Valve2Pos
 LIBRARY   : PlantLib.Equipment  version 1.2.0
 PURPOSE   : Two-position valve control with limit switch feedback and
             travel-time supervision.

 COMPATIBILITY
   1.0.x -> 1.2.x : drop-in; new optional input i_Cfg_TravelTime defaults to T#5S.
   2.0.0 (planned): interface change; see migration notes.

 CHANGE LOG
   Rev    Date        Ref      Description
   1.0.0  2025-01-14  CR-0301  Initial release.
   1.1.0  2025-03-02  CR-0412  Added travel-time supervision.
   1.2.0  2025-06-20  CR-0455  Added optional manual-override input.
==============================================================================*)
```

Whether version constants should be outputs, parameters, or metadata depends on the platform. Exposing them as outputs consumes memory and interface space, so choose a method that fits the platform and the project's constraints.

#### Library-Level Versus Element-Level Versioning

| Approach | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Library-level version | The whole library has one version; any change increments it | Simple; one version to record | Unchanged elements are re-released; consumers upgrade even when nothing relevant changed |
| Element-level version | Each element has its own version; the library version summarizes the set | Precise traceability of what changed | More bookkeeping |
| Hybrid | Library version plus element revision fields | Practical balance | Requires a defined rule for how element changes drive the library version |

A common hybrid rule: the library's MAJOR version increments if any element has a breaking change, its MINOR increments if any element gains functionality, and its PATCH increments otherwise.

### Repository and Storage

| Option | Description | Considerations |
| --- | --- | --- |
| Dedicated version-controlled repository per library | Each library has its own repository with tags per release | Clean history and release tags; needs cross-repository coordination |
| Monorepo of libraries | All libraries in one repository | Atomic changes across libraries; coarse access control |
| Vendor library manager or repository | Platform-provided library installation and repository features | Integrated with the tool; capabilities and format vary |
| Artifact repository | A store for released packages (zip, library files) with checksums | Good for distribution and traceability; separates source from binaries |
| Shared network folder | Library files in a shared location | Weak: no history, no access control, silent overwrites. Avoid |

Recommended structure for a library repository:

```plaintext
plant-lib-equipment/
├── README.md                 Purpose, scope, how to use, supported platform/tool versions
├── CHANGELOG.md              Release history in reverse chronological order
├── MIGRATION.md              Upgrade steps between MAJOR versions
├── VERSION                   Current version identifier
├── src/
│   ├── types/                UDTs and enumerations
│   ├── base/                 Base-layer blocks
│   └── equipment/            Equipment-layer blocks
├── hmi/                      Faceplates and graphic objects matching block versions
├── tests/
│   ├── unit/                 Simulation test cases per block
│   ├── reference-project/    Project that uses every element
│   └── results/              Recorded test evidence per release
├── docs/                     Reference documentation per element
├── tools/                    Export, lint, package, and checksum scripts
└── manifest.yaml             Contents, versions, dependencies, checksums
```

Keep HMI objects (faceplates, graphics, alarm templates) in the same release as the logic they depend on, because a data-layout change in a UDT usually requires a matching faceplate change.

### Library Manifest and Release Packaging

A **manifest** records what a release contains and what it requires, so a consumer can verify it.

**Example**

```yaml
library: PlantLib.Equipment
version: 1.2.0
release_date: 2025-06-20
status: released            # draft | release-candidate | released | deprecated | withdrawn
platform:
  engineering_software: "<vendor tool name and version range>"
  firmware: "<supported firmware range>"
dependencies:
  - name: PlantLib.Base
    version: ">=1.4.0 <2.0.0"
elements:
  - { name: FB_Valve2Pos,   version: 1.2.0, type: function_block }
  - { name: FB_Motor,       version: 2.0.3, type: function_block }
  - { name: UDT_Valve,      version: 1.1.0, type: data_type }
  - { name: E_ValveState,   version: 1.0.0, type: enumeration }
hmi:
  - { name: Faceplate_Valve2Pos, version: 1.2.0 }
change_requests: [CR-0412, CR-0455]
breaking_changes: []
deprecated_elements: []
test_evidence: tests/results/1.2.0/
package:
  file: PlantLib.Equipment-1.2.0.zip
  checksum_sha256: "<checksum>"
approvals:
  engineering: "<name>, 2025-06-18"
  quality: "<name>, 2025-06-19"
```

Placeholder values in angle brackets indicate fields to fill with real data. The manifest syntax shown is illustrative and is not a vendor standard.

Packaging practices:

- Build the release package by script from a tagged commit, so it is reproducible.
- Generate a checksum for the package and store it with the manifest, so integrity can be verified before use.
- Never modify a released package. If an error is found, publish a new version.
- Archive the engineering software version and installers needed to open the release.

### Dependency Management

```mermaid
flowchart TD
    P["Project: Line2Control"] --> E["PlantLib.Equipment 1.2.0"]
    P --> A["PlantLib.Alarms 1.0.4"]
    E --> B["PlantLib.Base >=1.4.0 <2.0.0"]
    A --> B
    B --> S["PlantLib.Platform (vendor adapters)"]
```

| Practice | Rationale |
| --- | --- |
| Declare dependencies and version ranges explicitly | Makes compatibility knowable |
| Keep the dependency graph acyclic | Cycles block independent versioning |
| Minimize dependencies per library | Fewer upgrade constraints |
| Prefer depending on stable base layers | Base layers change less often |
| Resolve to a single version of each library per project | Two versions of one library in one project can cause conflicts, depending on the platform |
| Record the resolved set of versions per project | Provides a bill of materials |
| Avoid "latest" or floating references in production projects | Prevents unplanned changes |

**Diamond dependency problem.** If Library X requires `Base >=1.4.0 <2.0.0` and Library Y requires `Base >=2.0.0`, a project cannot use both unless one of them is upgraded. The version-range and MAJOR-increment rules make such conflicts visible before release.

A **project bill of materials** is a record of exactly what a project contains:

**Example**

```yaml
project: Line2Control
release: v3.4.0
libraries:
  PlantLib.Equipment: 1.2.0
  PlantLib.Alarms: 1.0.4
  PlantLib.Base: 1.4.2
  PlantLib.Platform: 1.1.0
hmi_libraries:
  PlantLib.Faceplates: 1.2.0
tools:
  engineering_software: "<tool and version>"
```

### Library Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> ReleaseCandidate: Feature complete, tests pass
    ReleaseCandidate --> Draft: Defects found
    ReleaseCandidate --> Released: Validation and approval
    Released --> Deprecated: Replaced by newer MAJOR or element retired
    Deprecated --> Withdrawn: Support period ended
    Released --> Withdrawn: Serious defect, do not use
    Withdrawn --> [*]
```

| State | Meaning | Allowed use |
| --- | --- | --- |
| Draft | Under development | Development projects only |
| Release candidate | Complete and under validation | Test and simulation only |
| Released | Approved and supported | New and existing projects |
| Deprecated | Still supported, not recommended for new work | Existing projects; no new use |
| Withdrawn | Not supported, or recalled due to a defect | Replace as soon as practical |

**Withdrawal and recall.** If a released version is found to contain a serious defect, mark it **withdrawn** in the manifest and the changelog, notify all known consumers, and publish a corrected version. Do not delete the withdrawn version, because projects already using it must remain reproducible, and the record of the defect must remain available.

### Release Process

```mermaid
flowchart LR
    A["Change request approved"] --> B["Develop on branch"]
    B --> C["Lint, static analysis, code review"]
    C --> D["Unit tests in simulation"]
    D --> E["Reference project regression"]
    E --> F{"All pass?"}
    F -->|"No"| B
    F -->|"Yes"| G["Update version, changelog, migration notes"]
    G --> H["Build package and checksum from tag"]
    H --> I["Approval and release record"]
    I --> J["Publish to repository and notify consumers"]
```

Release checklist items:

| Item | Description |
| --- | --- |
| Version number | Chosen by the semantic rules and applied to the elements and manifest |
| Changelog | What changed, why, and which change requests |
| Migration notes | Required steps for consumers, especially for MAJOR releases |
| Test evidence | Unit test results and reference project regression results |
| Compatibility statement | Supported engineering software, firmware, and dependency versions |
| Documentation update | Element reference pages match the release |
| Approvals | Recorded sign-off by engineering and, where required, quality or safety |
| Tag | Immutable tag on the release commit |
| Package and checksum | Reproducible build with integrity record |
| Notification | Consumers informed, with the upgrade urgency and impact |

**Example: changelog entry**

```markdown
## [1.2.0] - 2025-06-20
### Added
- FB_Valve2Pos: optional input `i_Cmd_ManualOverride` (default FALSE; no change for existing callers).
- Faceplate_Valve2Pos: manual-override indication.

### Fixed
- FB_Valve2Pos: travel fault could re-latch on the scan after reset when limit switches
  were still travelling (CR-0455).

### Changed
- None

### Deprecated
- FB_Valve2PosLegacy: replaced by FB_Valve2Pos; removal planned for 2.0.0.

### Upgrade notes
- Drop-in for 1.0.x and 1.1.x consumers. Download required for affected controllers.
- Regression: re-run valve test plan TP-0412 on one controller before fleet adoption.
```

### Consuming Libraries in Projects

| Practice | Rationale |
| --- | --- |
| Pin each project to explicit library versions | Reproducible builds and deployments |
| Upgrade libraries deliberately, as a change with its own change request | Library upgrade is a code change |
| Read the changelog and migration notes before upgrading | Understand the impact |
| Upgrade in a branch, rebuild, run lint and tests, review the diff | Same quality gate as any change |
| Test the upgrade in simulation, then on a non-production controller | Verifies behavior |
| Upgrade one controller or machine first (pilot), then roll out | Limits risk |
| Never edit library elements inside a project | Local edits break the link and block fix propagation |
| Request library changes through the library owner | Keeps one source of truth |
| Record the new versions in the release manifest and bill of materials | Traceability |

#### Handling Local Modifications

If a project needs behavior the library does not provide:

```mermaid
flowchart TD
    A["Project needs different behavior"] --> B{"Achievable with parameters or configuration?"}
    B -->|"Yes"| C["Use existing parameters"]
    B -->|"No"| D{"Useful to other projects?"}
    D -->|"Yes"| E["Request library enhancement (new MINOR version)"]
    D -->|"No"| F["Create a project-specific wrapper block that calls the library element"]
    F --> G["If the library element must be forked, rename it and record the fork and its source version"]
```

- **Wrap, do not edit.** A wrapper block that calls the library element and adds local behavior leaves the library element untouched and upgradeable.
- **If a fork is unavoidable**, rename the forked element so it cannot be mistaken for the original, record the source version it was forked from, and schedule a review to reconcile or retire the fork.
- A forked copy that retains the original name is the most hazardous case, because tools and people will treat it as the official version.

### Compatibility Strategies and Migration

| Strategy | Description | Use when |
| --- | --- | --- |
| Backward-compatible extension | Add optional inputs with defaults that preserve old behavior | Adding features in MINOR releases |
| Deprecate then remove | Keep the old element, mark it deprecated, remove only in a later MAJOR release | Replacing an element |
| Parallel elements | Publish `FB_Motor` (old) and `FB_MotorV2` (new) side by side | Large interface changes with a long migration period |
| Adapter block | A thin block that presents the old interface on top of the new implementation | Migrating many callers gradually |
| Data migration routine | A one-time routine that converts retained data from the old layout to the new | UDT changes affecting retained or communicated data |
| Automated migration script | A script that rewrites callers in exported text | Large fleets with text-export support (verify the platform's capability) |

**Data layout changes are the most dangerous.** Changing a UDT used in retained memory, recipes, communications, or HMI tags can silently corrupt values or break external consumers. Treat any layout change as MAJOR, plan the data migration explicitly, and test with realistic retained data.

**Example: migration notes**

```markdown
## Migrating FB_Motor 1.x to 2.0

### What changed
- Input `i_Start` renamed to `i_Cmd_Run` (level-sensitive instead of pulse).
- Output `o_Fault` split into `o_Fault_NoStart`, `o_Fault_Stuck`, `o_Fault_Lost`.
- UDT_Motor: member order changed; size increased from 12 to 16 bytes.

### Required steps
1. Replace `i_Start` pulse logic with a maintained run request.
2. Map `o_Fault` consumers to the three new outputs (or use the provided `FB_MotorAdapter`).
3. Re-import faceplate Faceplate_Motor v2.0.
4. Reset retained UDT_Motor data (values are re-initialized; recipes are not affected).
5. Re-run the motor test plan TP-MOTOR-02.

### Compatibility adapter
`FB_MotorAdapter` presents the 1.x interface over the 2.0 implementation. It is deprecated
and will be removed in 3.0.
```

### Testing Libraries

Library defects multiply across every consumer, so library testing deserves more rigor than application testing.

| Test level | Purpose |
| --- | --- |
| Unit tests per element | Verify behavior in isolation, including fault and boundary conditions |
| Interface tests | Verify that callers can connect to every input and output with the documented types |
| Reference project regression | A project that uses every library element, rebuilt and re-tested at each release |
| Backward compatibility tests | Run the previous release's test suite against the new release |
| Fault-injection tests | Verify safe-state behavior on sensor, comms, and feedback failures |
| Scan-time measurement | Detect execution-time regressions |
| Memory footprint check | Detect growth in data and code size |
| Upgrade tests | Upgrade a reference project from the previous version and verify retained data handling |
| Cross-platform or firmware tests | Verify on each supported controller family and firmware range |

**Example**

A test case record for a library element:

| Test | Stimulus | Expected | Result |
| --- | --- | --- | --- |
| VLV-01 | Command open, open limit made within travel time | `o_Sts_Open` TRUE, no fault | ☐ |
| VLV-02 | Command open, no limit within travel time | `o_Sts_Faulted` TRUE, output de-energized | ☐ |
| VLV-03 | Both limits TRUE | Limit-conflict fault | ☐ |
| VLV-04 | Reset while command still present | Reset refused | ☐ |
| VLV-05 | Interlock lost while open | Output de-energizes immediately | ☐ |
| VLV-06 | `i_Cfg_TravelTime` set to T#0S | Configuration error, safe output | ☐ |
| VLV-07 | Controller first scan with command TRUE | No unexpected output pulse | ☐ |

Store the results with the release, tied to the exact version tested.

### Automation and Tooling

| Automation | Purpose |
| --- | --- |
| Scripted export of library elements to text | Enables diffing, linting, and analysis |
| Lint and static analysis in CI | Enforces naming, header, and defensive-coding rules on every change |
| Automated unit tests in simulation | Regression detection |
| Version consistency check | Confirms that the version in the manifest, changelog, headers, and tag agree |
| Manifest and checksum generation | Reproducible, verifiable packages |
| Dependency graph validation | Detects cycles and version conflicts |
| Consumer scan | Lists which projects use which library versions (drift and upgrade planning) |
| Changelog presence check | Blocks releases without notes |

**Example**

A script that checks version consistency between the `VERSION` file, the manifest, and the latest changelog entry (a heuristic starting point):

```python
import re
import sys
from pathlib import Path

SEMVER = re.compile(r"^\d+\.\d+\.\d+(?:-[0-9A-Za-z.]+)?$")


def read_version_file(root):
    return (root / "VERSION").read_text(encoding="utf-8").strip()


def read_manifest_version(root):
    for line in (root / "manifest.yaml").read_text(encoding="utf-8").splitlines():
        m = re.match(r"^version:\s*([^\s#]+)", line)
        if m:
            return m.group(1)
    return None


def read_changelog_version(root):
    for line in (root / "CHANGELOG.md").read_text(encoding="utf-8").splitlines():
        m = re.match(r"^##\s*\[(\d+\.\d+\.\d+[^\]]*)\]", line)
        if m:
            return m.group(1)
    return None


def main(path):
    root = Path(path)
    versions = {
        "VERSION file": read_version_file(root),
        "manifest.yaml": read_manifest_version(root),
        "CHANGELOG.md": read_changelog_version(root),
    }
    problems = []
    for source, v in versions.items():
        if v is None:
            problems.append(f"{source}: version not found")
        elif not SEMVER.match(v):
            problems.append(f"{source}: '{v}' is not a valid MAJOR.MINOR.PATCH version")
    if len({v for v in versions.values() if v}) > 1:
        problems.append(f"version mismatch: {versions}")

    for p in problems:
        print("ERROR:", p)
    print("OK" if not problems else f"{len(problems)} problem(s)")
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
```

**Output**



```
ERROR: version mismatch: {'VERSION file': '1.2.0', 'manifest.yaml': '1.2.0', 'CHANGELOG.md': '1.1.0'}
1 problem(s)
```

The script assumes the file layout shown earlier. Adapt the parsing to your own manifest and changelog formats.

### Documentation of Library Elements

Each element needs reference documentation that a consumer can rely on without reading the source.

| Section | Content |
| --- | --- |
| Purpose | What the element does and where it is intended to be used |
| Interface | Every input, output, and parameter with type, unit, range, default |
| Behavior | State diagram or description, including timing |
| Fault behavior | Safe state, fault outputs, latching, reset rules |
| Initialization | First-scan and restart behavior |
| Usage rules | Call once per scan, task restrictions, memory use |
| Example | A minimal, correct call |
| Version history | Changes by version |
| Compatibility | Supported platforms, firmware, dependency versions |
| Test reference | Test plan and result identifiers |

Generate documentation from structured block headers where tooling allows, so documentation and code cannot drift apart.

### Governance and Ownership

| Role | Responsibility |
| --- | --- |
| Library owner | Accountable for the library's design, quality, and roadmap |
| Maintainers | Review and merge changes; prepare releases |
| Contributors | Propose changes through the defined process |
| Consumers | Report defects and requests; plan upgrades |
| Approver (quality or safety) | Signs off releases, especially for safety-related elements |
| Library board (optional) | Coordinates standards across sites and teams |

Governance elements:

1. **Contribution process.** Changes enter through a change request, branch, review, and test, like any other code.
2. **Backward compatibility policy.** State how long deprecated elements remain supported and how many MAJOR versions are maintained concurrently.
3. **Support policy.** Define which versions receive defect fixes (for example the current and previous MAJOR version).
4. **Intake of defects.** A tracked process for reporting library defects, with severity and notification rules.
5. **Change control.** Library releases follow the same change-management and approval rules as application code.
6. **Access control.** Only maintainers may publish releases; consumers have read access.
7. **Periodic review.** Review the library for unused elements, duplicated functionality, and outdated design.

### Multi-Site and Fleet Management

| Concern | Practice |
| --- | --- |
| Visibility | Maintain a register of which project and controller uses which library versions |
| Upgrade planning | Group consumers by library version; plan rollouts by risk and downtime window |
| Support burden | Limit the number of concurrently supported versions |
| Defect notification | Identify affected sites immediately from the register when a defect is found |
| Site variation | Express differences through configuration data and parameters, not forked libraries |
| Drift detection | Periodically compare each controller against its recorded project baseline and library versions |
| Rollback | Keep every released version and project baseline available to restore |

**Example: fleet register**

| Site | Machine | Controller | Project release | Equipment lib | Alarms lib | Last verified |
| --- | --- | --- | --- | --- | --- | --- |
| A | Line 1 | PLC_A1 | v3.4.0 | 1.2.0 | 1.0.4 | 2025-06-30 |
| A | Line 2 | PLC_A2 | v3.2.1 | 1.1.0 | 1.0.3 | 2025-05-12 |
| B | Packer | PLC_B1 | v2.9.0 | 1.0.2 | 1.0.1 | 2025-04-02 |

Such a register enables questions like "which machines use `FB_Valve2Pos` earlier than 1.1.0, which has the travel supervision?" to be answered in seconds.

### Safety-Related and Regulated Libraries

| Concern | Practice |
| --- | --- |
| Separation | Keep safety-related library elements separate from standard elements, with stricter change control |
| Validation per release | Every release of a safety-related element is verified and validated under the project's safety plan and the applicable standards (for example IEC 61508, IEC 61511, IEC 62061, ISO 13849) |
| Certified libraries | Where a vendor supplies certified safety function blocks, use them as supplied, at the certified version, and follow the vendor's safety manual |
| Signature and checksum records | Record program or library signatures where the platform provides them, and verify them after download |
| Immutable releases | No edits to released safety elements; new versions follow the full change process |
| Traceability | Link each release to requirements, hazard analysis, verification, and approvals |
| Audit trail | Keep release records, test evidence, and approvals for the retention period required |
| Regulated industries | Align release records with the quality system, including electronic record and validation requirements such as those in GAMP 5 and 21 CFR Part 11 where applicable |

Library versioning supports these obligations by providing identity and traceability, but compliance depends on documented procedures, qualified personnel, and validation.

### Security Considerations

- Libraries may contain proprietary know-how. Control access to repositories and packages.
- Verify package integrity with checksums or signatures before use.
- Protect against unauthorized modification of released packages. Use read-only release storage and restricted publish rights.
- Avoid embedding credentials, keys, or site-specific secrets in library code.
- Source-protection and know-how-protection features offered by engineering tools can restrict viewing and editing, but they also limit review and troubleshooting. Decide deliberately which elements are protected, and securely escrow passwords or keys in an approved system.
- Be cautious with third-party and vendor libraries. Verify their provenance and review their release notes for behavior changes before upgrading.

### Third-Party and Vendor Libraries

| Practice | Rationale |
| --- | --- |
| Record the exact vendor library version in the project bill of materials | Traceability |
| Review vendor release notes before adopting an update | Behavior may change |
| Test vendor updates like internal releases | Vendor releases are not validated for your application |
| Keep archived copies of the vendor library versions in use | Vendor repositories may remove old versions |
| Wrap vendor blocks in your own equipment blocks | Isolates your projects from vendor interface changes |
| Check license terms for redistribution and use | Legal compliance |
| Note platform and firmware compatibility ranges | Prevent unsupported combinations |

### Retiring and Archiving Libraries

1. Mark elements **deprecated** in the manifest, headers, and documentation, with the replacement and the planned removal version.
2. Announce the deprecation with a timeline.
3. Remove deprecated elements only in a **MAJOR** release.
4. **Archive** every released version indefinitely, or for the required retention period, with its manifest, test evidence, and the required engineering software version.
5. Record the end-of-support date for each version in the register.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Copying library code into projects and editing it | Divergence; fixes cannot propagate | Use the library as released; wrap instead of editing |
| Forked element with the original name | Impossible to know which version is which | Rename forks and record their origin |
| "Latest" or floating library references | Unplanned behavior change on rebuild | Pin exact versions |
| No version recorded in the project | Cannot determine what runs on a machine | Project bill of materials and in-asset version identifiers |
| Changing interface without a MAJOR increment | Breaks consumers silently | Apply semantic rules strictly |
| Changing UDT layout casually | Corrupt retained data and broken communications | Treat as MAJOR with data migration |
| Releasing without tests | Defects multiply across the fleet | Unit and reference project regression |
| Overwriting a released package | Reproducibility lost | Immutable releases; new version for fixes |
| Deleting old versions | Existing projects cannot be rebuilt or audited | Archive all releases |
| Circular dependencies | Cannot version independently | Layered architecture, acyclic graph |
| One enormous "everything" library | Every change forces every consumer to upgrade | Split by domain and layer |
| Library on a shared network drive with no history | Silent overwrites, no traceability | Version-controlled repository |
| Library owner undefined | Nobody accountable; the library decays | Assign an owner and a review cadence |
| Silent behavior change under a PATCH number | Consumers trust the number and skip testing | Classify conservatively |
| Upgrading libraries during commissioning without testing | Unverified change at the worst time | Treat upgrades as controlled changes |
| Ignoring HMI objects in versioning | Faceplates and logic mismatch | Release HMI objects with the logic they match |
| Over-generalized blocks with many options | Complex, hard to test | Prefer focused blocks and wrappers |
| No deprecation policy | Old elements never removed; clutter grows | Deprecate, announce, remove in MAJOR release |

### Adoption Roadmap

```mermaid
flowchart TD
    A["1. Inventory existing reusable code and its copies across projects"] --> B["2. Identify duplicates and choose the best version of each element"]
    B --> C["3. Define architecture: layers, naming, interface standards"]
    C --> D["4. Create library repositories, manifest format, and release process"]
    D --> E["5. Build tests and a reference project; establish baseline v1.0.0"]
    E --> F["6. Pilot in one project; collect feedback"]
    F --> G["7. Migrate projects gradually; record versions in bills of materials"]
    G --> H["8. Add CI: lint, tests, version checks, packaging"]
    H --> I["9. Establish governance, support policy, and fleet register"]
    I --> J["10. Review and evolve through regular retrospectives"]
```

Start with the most duplicated, highest-value elements (motor, valve, analog input, alarm handling). A small, well-tested, well-versioned library delivers more value than a large, unmanaged one.

### Review Checklist

- [ ] Does each library have a named owner, a documented scope, and a support policy?
- [ ] Is the platform's library model (linked or embedded) understood, with a versioning approach to match?
- [ ] Is a version scheme defined, with rules for what constitutes a MAJOR, MINOR, and PATCH change?
- [ ] Is the version readable from the project or controller, not only from external records?
- [ ] Does every release have a changelog entry, migration notes where needed, and a manifest?
- [ ] Are release packages built by script from an immutable tag, with checksums?
- [ ] Is the dependency graph declared, acyclic, and free of version conflicts?
- [ ] Do projects pin exact library versions and record them in a bill of materials?
- [ ] Is local editing of library elements prohibited, with a wrapper or fork-and-rename procedure?
- [ ] Are UDT and data layout changes treated as MAJOR, with a data migration plan?
- [ ] Are libraries tested with unit tests, a reference project, backward compatibility tests, and fault-injection tests?
- [ ] Are HMI objects and alarm templates released together with the logic they depend on?
- [ ] Is there a deprecation and withdrawal process, and are all released versions archived?
- [ ] Is a fleet register maintained, showing which machine uses which library versions?
- [ ] Are safety-related library elements separated, validated per release, and under stricter change control?
- [ ] Are vendor and third-party libraries recorded, tested, and archived?
- [ ] Are library upgrades handled as controlled changes with review, testing, pilot, and rollback plan?

**Conclusion**

Library management and versioning turn reusable PLC code from a set of copied blocks into a governed product line. The core practices are consistent: design focused elements with stable, documented interfaces and safe defaults; layer libraries so dependencies flow in one direction; version releases with semantic rules that treat behavior and data-layout changes conservatively; record exact versions in every project through manifests and bills of materials; release through a scripted, tested, approved, and immutable process; and consume libraries by upgrading deliberately rather than editing locally. Strong tests, a reference project, change logs, migration notes, deprecation policies, and a fleet register let a team fix a defect once and know exactly which machines are affected. Safety-related and regulated libraries add stricter validation, traceability, and change control. Because library mechanisms, version resolution, retention behavior, and upgrade procedures differ across vendors, platforms, and software versions, confirm the specifics in your platform documentation and prove each upgrade path by testing before applying it to live equipment.

**Related Topics**

- Version Control for Control Projects
- Branching and Merging Strategies
- Semantic Versioning and Release Management
- Function Block and Add-On Instruction Library Design
- User-Defined Data Types and Structured Data Design
- Defensive Programming
- Unit Testing for Function Blocks
- Code Review Practices
- Static Analysis and Linting for PLC Code
- Change Management and Management of Change (MOC) Procedures
- HMI Faceplate and Alarm Template Libraries
- Fleet Configuration Management and Drift Detection