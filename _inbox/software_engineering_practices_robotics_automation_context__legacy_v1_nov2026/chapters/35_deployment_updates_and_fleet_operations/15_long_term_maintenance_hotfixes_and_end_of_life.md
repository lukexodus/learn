## Long Term Maintenance, Hotfixes, and End of Life


### Overview

Robots are shipped once and then operated for many years, often longer than the software ecosystem they were built on. A warehouse AMR or an industrial manipulator may be in service for 7 to 15 years, while its operating system, middleware release, cloud API, and key components each have a support lifetime of 2 to 5 years. Long term maintenance (LTM), hotfix engineering, and end of life (EOL) management together close that gap. They define how long a release is supported, how fixes reach old and new releases safely, how emergencies bypass the normal release train without bypassing safety, and how a product, version, or hardware generation is retired without stranding customers or creating unmanaged risk.

Robotics adds constraints that ordinary software maintenance rarely faces:

- **Physical consequences.** A defective patch can move a heavy machine unexpectedly. Patches touching safety functions may need re-validation, not just regression testing.
- **Heterogeneous, long-lived fleets.** Several hardware revisions, several firmware series, and several middleware distributions run side by side for years.
- **Intermittent connectivity.** Some robots are offline for weeks or months, so they miss entire patch campaigns and return carrying stale software, expired certificates, or incorrect clocks.
- **Hardware-coupled software.** Drivers, calibration, and BSPs (board support packages) depend on components that suppliers discontinue.
- **Regulated environments.** Machinery safety rules, cybersecurity regulation, and customer contracts impose minimum support periods and vulnerability-handling duties.

**Key Points**

- Support is a *commitment with a defined scope and end date*, published as policy. It is not an open-ended promise to keep fixing everything.
- Maintain the fewest branches that satisfy the commitments. Every extra supported branch multiplies backport, test, and security-tracking cost.
- Fix upstream first (in the mainline), then backport. Never let a hotfix exist only on a release branch.
- A hotfix is a *smaller, faster path through the same quality gates*, not a path around them.
- The hardest part of long-term support is often *recoverability of the build and test environment*, not the code.
- EOL is a managed process with announcements, final releases, data and key handling, and decommissioning. It is not just a date on a wiki.
- Specific dates, tool flags, and regulatory scopes change over time. Verify them against current official sources before relying on them.

---

### Foundational Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **LTS / LTM** | Long Term Support / Long Term Maintenance. A release series that receives only fixes (bug, security) for an extended, defined period. |
| **Release train** | A regular cadence of releases (for example, monthly or quarterly) that features board when ready. |
| **Release branch (maintenance branch)** | A branch cut from the mainline at release time, receiving only approved fixes. |
| **Backport** | Applying a fix, made first on a newer line, to an older supported release branch (often via `git cherry-pick`). |
| **Forward-port** | Applying a fix made on an old branch to a newer one. Done only when the fix was authored on the old branch first. |
| **Patch release** | A release containing only fixes, typically incrementing the third number of a version such as `4.2.7` to `4.2.8`. |
| **Hotfix** | An out-of-band, minimal, expedited fix for a critical defect or vulnerability, released ahead of the regular schedule. |
| **EOS / EOSL** | End of Sale / End of Service Life. EOS stops new sales. EOSL stops support. |
| **EOL** | End of Life. After this date the vendor makes no fix commitments for the version or product. |
| **ESM** | Extended Security Maintenance. A (usually paid) period after standard support where only security fixes ship. |
| **PCN / EOL notice** | Product Change Notification or end-of-life notice from a component supplier. |
| **LTB** | Last-Time Buy. The final window to purchase a discontinued component. |
| **CVE / CVSS / KEV / EPSS** | Public vulnerability identifier / severity scoring system / catalog of vulnerabilities known to be exploited / probability-of-exploitation estimate. |
| **SBOM** | Software Bill of Materials: a machine-readable inventory of components in a build. |
| **VEX** | Vulnerability Exploitability eXchange: a statement of whether a listed vulnerability actually affects a given product. |
| **PSIRT** | Product Security Incident Response Team. |
| **SemVer** | Semantic Versioning (`MAJOR.MINOR.PATCH`): major for breaking changes, minor for compatible features, patch for compatible fixes. |

#### Lifecycle Phases

A release series typically passes through the following phases. The names vary by organization, but the separation of *what changes are allowed* in each phase is the useful part.

| Phase | New features | Bug fixes | Security fixes | Typical audience |
| --- | --- | --- | --- | --- |
| **Preview / beta** | Yes | Yes | Yes | Lab, early adopters |
| **Active (general availability)** | Yes | Yes | Yes | Whole fleet |
| **Maintenance (LTM)** | No | Critical and selected | Yes | Sites that cannot upgrade often |
| **Extended (ESM)** | No | No (or contract-only) | Yes, often paid | Locked-down or regulated sites |
| **EOL** | No | No | No | None. Must be migrated or retired |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-label="Release lifecycle timeline (svg_diagram)">
<title>Release Lifecycle Timeline (svg_diagram)</title>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Release Lifecycle Timeline (svg_diagram)</text>
<rect x="30" y="80" width="100" height="50" fill="#e0e7ff" stroke="#4338ca" stroke-width="2" />
<text x="80" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">Preview</text>
<rect x="130" y="80" width="260" height="50" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="260" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">Active (features + fixes)</text>
<rect x="390" y="80" width="220" height="50" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="500" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">Maintenance (LTM)</text>
<rect x="610" y="80" width="180" height="50" fill="#ffedd5" stroke="#c2410c" stroke-width="2" />
<text x="700" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">Extended (security only)</text>
<rect x="790" y="80" width="80" height="50" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="830" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111827">EOL</text>
<line x1="130" y1="140" x2="130" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#arrLc)" />
<text x="130" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">GA release</text>
<line x1="390" y1="140" x2="390" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#arrLc)" />
<text x="390" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Feature freeze</text>
<line x1="500" y1="140" x2="500" y2="235" stroke="#374151" stroke-width="2" marker-end="url(#arrLc)" />
<text x="500" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">EOL announced</text>
<line x1="610" y1="140" x2="610" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#arrLc)" />
<text x="610" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">End of standard support</text>
<line x1="790" y1="140" x2="790" y2="235" stroke="#374151" stroke-width="2" marker-end="url(#arrLc)" />
<text x="790" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">End of life</text>
<text x="30" y="300" font-family="sans-serif" font-size="12" fill="#111827">The EOL announcement lands well before end of standard support so customers have time to plan migrations.</text>
<text x="30" y="320" font-family="sans-serif" font-size="12" fill="#111827">Each phase narrows what is allowed to change, which bounds both risk and maintenance cost.</text>
</svg>

```mermaid
stateDiagram-v2
    [*] --> Preview
    Preview --> Active: GA release
    Active --> Maintenance: Feature freeze
    Maintenance --> Extended: Standard support ends
    Maintenance --> EndOfLife: No extended offering
    Extended --> EndOfLife: Extended support ends
    EndOfLife --> Decommissioned: Fleet migrated or retired
    Decommissioned --> [*]
    Active --> Active: Patch releases
    Maintenance --> Maintenance: Critical fix and security patches
```

---

### Support Policy Design

#### Defining Commitments

A support policy answers five questions for every supported series:

1. **What is covered?** Software versions, hardware revisions, cloud APIs, and protocols.
2. **What kinds of fixes?** Security only, security plus critical bugs, or everything.
3. **For how long?** Dates for end of active support, end of maintenance, and end of life.
4. **With what response targets?** Triage and fix times by severity.
5. **Under what conditions?** Customers must be within an allowed number of patch levels, use supported hardware, and have connectivity to receive updates.

Publish the policy as data, not only as prose, so tooling (fleet dashboards, CI, customer portals) can enforce it:

```yaml
# support-matrix.yaml
series:
  "3.4":
    status: maintenance
    hardware: ["B1", "B2"]
    full_support_until: 2025-06-30
    security_support_until: 2026-12-31
    successor: "4.2"
  "4.2":
    status: active
    hardware: ["B2", "C1", "C2"]
    full_support_until: 2027-06-30
    security_support_until: 2029-06-30
    successor: "5.0"
  "5.0":
    status: active
    hardware: ["C1", "C2", "D1"]
    full_support_until: 2028-12-31
    security_support_until: 2031-12-31
policy:
  max_concurrent_supported_series: 3
  min_announcement_before_eol_months: 12
  upgrade_path_rule: "N to N+1 minor series; skipping series requires a bridge release"
```

Fleet tooling can then classify every robot against that policy:

**Example**

```python
from collections import Counter
from datetime import date

SERIES = {
    "3.1": {"full_until": date(2022, 12, 31), "security_until": date(2024, 6, 30)},
    "3.4": {"full_until": date(2025, 6, 30),  "security_until": date(2026, 12, 31)},
    "4.2": {"full_until": date(2027, 6, 30),  "security_until": date(2029, 6, 30)},
    "5.0": {"full_until": date(2028, 12, 31), "security_until": date(2031, 12, 31)},
}

def phase(version: str, today: date) -> str:
    series = ".".join(version.split(".")[:2])
    s = SERIES.get(series)
    if s is None:
        return "unknown"
    if today <= s["full_until"]:
        return "active"
    if today <= s["security_until"]:
        return "security-only"
    return "end-of-life"

fleet = [("AMR-001", "3.4.9"), ("AMR-002", "4.2.11"), ("AMR-003", "4.2.11"),
         ("AMR-004", "3.1.0"), ("AMR-005", "5.0.2")]
today = date(2026, 10, 6)
print(dict(sorted(Counter(phase(v, today) for _, v in fleet).items())))
```

**Output**



```
{'active': 3, 'end-of-life': 1, 'security-only': 1}
```

#### Cost Model for Maintained Branches

A simplified, illustrative model of total maintenance cost across $N_b$ supported branches is:

$$C_{\text{maint}} = \sum_{i=1}^{N_b}\left(c_0 + c_d\,D_i + c_v\,V_i\right)$$

where $c_0$ is fixed overhead per branch (CI capacity, release process, documentation), $D_i$ is the divergence of branch $i$ from the mainline (for example, commits touching shared code since the branch point), $c_d$ is the backport effort per unit of divergence, and $V_i$ is the validation cost (hardware-in-the-loop time, soak tests, safety review) with unit cost $c_v$.

Divergence grows roughly linearly with branch age. If the mainline changes shared code at rate $r$, then $D_i(t) \approx r\,(t - t_i)$ for a branch cut at time $t_i$. [Inference] In practice, backport difficulty tends to grow faster than linearly because conflicts compound, so the oldest branches are disproportionately expensive. This motivates limiting the number of concurrent branches, using fixed support windows, and keeping interfaces between modules stable so fixes apply cleanly across versions.

---

### Branching and Release Engineering

#### Branching Strategy

The common pattern for LTM is **trunk plus release branches**:

- All development happens on `main`.
- A `release/X.Y` branch is cut at each minor release. Only fixes enter it, tagged `vX.Y.Z`.
- A fix lands on `main` first, then is cherry-picked to every affected supported release branch (**upstream-first**). This prevents *regressions on upgrade*, where a customer upgrades from `4.2.x` to `5.0.x` and a fix that existed only on `4.2` silently disappears.

Alternatives such as long-lived forks per customer or per hardware variant should be avoided where possible. They multiply the matrix. Prefer a single code base with hardware abstraction layers, configuration, and feature flags.

```mermaid
gitGraph
    commit id: "feat-A"
    branch release-4.2
    commit id: "4.2.0"
    checkout main
    commit id: "feat-B"
    branch fix-watchdog
    commit id: "fix"
    checkout main
    merge fix-watchdog
    checkout release-4.2
    cherry-pick id: "fix"
    commit id: "tag-4.2.1"
```

#### Backport Workflow

```bash
#!/usr/bin/env bash
# backport.sh <fix-sha> <branch> [<branch> ...]
set -euo pipefail
FIX_SHA="$1"; shift
ORIG=$(git rev-parse --abbrev-ref HEAD)

for BR in "$@"; do
  git fetch origin "$BR"
  NEW="backport/${FIX_SHA:0:8}-to-${BR//\//-}"
  git switch -c "$NEW" "origin/$BR"
  # -x appends "(cherry picked from commit <sha>)" for traceability
  if git cherry-pick -x "$FIX_SHA"; then
    git push -u origin "$NEW"
    echo "OK: opened backport branch $NEW"
  else
    git cherry-pick --abort
    echo "CONFLICT on $BR: manual backport required"
  fi
  git switch "$ORIG"
done
```

Determining which supported branches *need* the fix requires care, because a cherry-picked commit has a different SHA than the original. Search for the `-x` trailer rather than relying on `--contains` for the fix:

```python
import subprocess

def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], text=True)

def release_branches(pattern: str = "origin/release/*") -> list[str]:
    return [b.strip() for b in git("branch", "-r", "--list", pattern).splitlines()]

def contains(branch: str, sha: str) -> bool:
    out = git("branch", "-r", "--list", branch, "--contains", sha)
    return bool(out.strip())

def has_backport(branch: str, fix_sha: str) -> bool:
    out = git("log", branch, "--grep", f"cherry picked from commit {fix_sha}", "--format=%H", "-1")
    return bool(out.strip())

def branches_needing_backport(bug_sha: str, fix_sha: str) -> list[str]:
    needed = []
    for br in release_branches():
        affected = contains(br, bug_sha)          # branch includes the buggy change
        fixed = contains(br, fix_sha) or has_backport(br, fix_sha)
        if affected and not fixed:
            needed.append(br)
    return sorted(needed)
```

If the defect was present from the first release of a series, no single introducing commit exists. In that case, use the earliest commit of the affected module or a manually curated affected-versions list in the advisory.

#### Version Numbering and Compatibility

- Use SemVer-like numbering for firmware series, with explicit **compatibility contracts** for each external interface: cloud APIs, fleet protocol, message schemas (for example ROS 2 interface definitions), configuration formats, and persisted data schemas.
- Maintain a **compatibility matrix** between firmware series, hardware revisions, fleet-manager versions, and robot-side middleware. The fleet-manager (control plane) must remain compatible with every *supported* robot series, which is called **version skew** tolerance.
- Mark deprecations in advance, with removal only in a major version, and keep a **deprecation register** with dates.

#### Long-Term Test Assets

Maintaining an LTS branch requires keeping its test infrastructure alive:

- **Hardware-in-the-loop (HIL) rigs** for every supported hardware revision.
- **Simulation scenarios** pinned to the simulator version used by that series.
- **Upgrade tests** from every supported predecessor version, including long skips.
- **Soak tests** for patch releases, since regressions in memory, file descriptors, or storage wear may need hours or days to appear.
- **Regression corpora**: recorded rosbags and scenarios that previously triggered defects, replayed on each patch.

---

### Hotfixes

#### What Qualifies

A hotfix is justified when the cost of waiting for the next regular patch release exceeds the added risk of an expedited path. Define criteria in advance so the decision is not improvised during an incident.

| Severity | Examples | Response target (illustrative) | Path | Rollout pace |
| --- | --- | --- | --- | --- |
| **S0: Safety or active exploitation** | Unintended motion, protective stop failure, remotely exploitable flaw being actively exploited | Mitigate in hours, fix in 1 to 3 days | Hotfix with abbreviated but mandatory gates, safety sign-off | Accelerated rings, kill switch ready |
| **S1: Fleet-impacting defect** | Boot loops, localization failures, data corruption, high-severity vulnerability | Fix in 3 to 7 days | Hotfix | Standard rings with shortened soak |
| **S2: Significant but contained** | Faults in a feature subset, medium-severity vulnerability | Next scheduled patch release | Regular patch train | Standard |
| **S3: Minor** | Cosmetic issues, rare edge cases | Backlog | Mainline, backport on demand | Standard |

These targets are illustrative starting points. Derive yours from contracts, risk assessment, and past incident data.

#### Hotfix Principles

1. **Minimal change.** Touch the fewest lines and modules that remove the hazard. Refactoring does not belong in a hotfix.
2. **Upstream-first.** Fix on `main`, then backport to affected release branches. If the emergency demands fixing a release branch first, open the mainline fix in parallel and track it until merged.
3. **Same gates, smaller scope.** Run the full suite for the changed component and its dependents, plus a targeted safety regression set. Skip nothing mandatory. Use a pre-agreed *hotfix test profile* so the shortened path is defined in advance.
4. **Two-person review** (author plus independent reviewer, with a safety reviewer when safety-relevant code or parameters are touched).
5. **Reproducible, signed build** from a tagged commit, with an SBOM.
6. **Staged rollout with automatic abort.** Even in an emergency, avoid pushing to the whole fleet at once, because a faulty hotfix is worse than the original defect.
7. **Mitigate first when a fix is slow.** A remote configuration change or feature kill switch can contain impact while the real fix is built.
8. **Record and review.** Every hotfix triggers a blameless postmortem to find how the defect escaped and whether process or tests need to change.

```mermaid
flowchart TD
    A["Defect or vulnerability reported"] --> B["Triage and severity classification"]
    B --> C{"Severity S0 or S1?"}
    C -->|"No"| D["Schedule in regular patch release"]
    C -->|"Yes"| E["Declare hotfix, assign incident commander"]
    E --> F{"Mitigation available without firmware?"}
    F -->|"Yes"| G["Apply remote config, feature kill switch, or speed limit"]
    F -->|"No"| H["Proceed directly to fix"]
    G --> H
    H --> I["Fix on main, minimal change"]
    I --> J["Backport to each affected supported branch"]
    J --> K["Hotfix test profile: unit, simulation, HIL, safety regression"]
    K --> L{"Gates pass?"}
    L -->|"No"| I
    L -->|"Yes"| M["Signed build, SBOM, safety and release approval"]
    M --> N["Staged rollout with automatic abort"]
    N --> O{"Health gates hold?"}
    O -->|"No"| P["Halt, roll back, reassess"]
    O -->|"Yes"| Q["Fleet-wide completion, advisory published"]
    Q --> R["Postmortem and process improvements"]
```

#### Example Hotfix Pipeline

The following GitHub Actions sketch shows the *shape* of an expedited but gated hotfix pipeline. The `./ci/*` scripts are placeholders for your own tooling.

```yaml
name: hotfix-release
on:
  push:
    tags: ["v*.*.*"]            # protected tags, creatable only by release managers

permissions:
  contents: read
  id-token: write

jobs:
  verify-lineage:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with: { fetch-depth: 0 }
      - name: Tag must descend from a release branch
        run: git branch -r --contains "$GITHUB_SHA" | grep -E 'origin/release/'
      - name: Mainline fix must exist or be linked
        run: ./ci/check_upstream_fix_linked.sh "$GITHUB_REF_NAME"

  test:
    needs: verify-lineage
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./ci/run_unit_and_component_tests.sh
      - run: ./ci/run_simulation_regression.sh --profile hotfix
      - run: ./ci/run_safety_regression.sh

  hil:
    needs: test
    runs-on: [self-hosted, hil-rig]
    steps:
      - uses: actions/checkout@v4
      - run: ./ci/run_hil_smoke_and_safety.sh --hardware-revisions all-supported

  build-sign:
    needs: hil
    runs-on: ubuntu-latest
    environment: hotfix-approval      # required reviewers: release manager and safety officer
    steps:
      - uses: actions/checkout@v4
      - run: ./ci/build_reproducible.sh          # builder image pinned by digest
      - run: ./ci/generate_sbom.sh
      - run: ./ci/sign_artifacts.sh              # signing key held in HSM or KMS
      - run: ./ci/publish_to_channel.sh --channel hotfix-ring0
```

#### Delivery and Rollout of a Hotfix

Fleet delivery should reuse the staged rollout mechanism used for ordinary updates, with tighter timing and explicit abort criteria. A **staged (canary) rollout** deploys to progressively larger groups (rings), checking health metrics at each stage before promoting.

```yaml
campaign: hotfix-4.2.12
channel: stable-4.2
rings:
  - name: lab
    selector: "cohort == 'lab'"
    soak: 1h
  - name: canary
    selector: "cohort == 'canary'"
    max_percent: 2
    soak: 6h
  - name: early
    selector: "region in ['site-a', 'site-b'] and online == true"
    max_percent: 15
    soak: 12h
  - name: general
    selector: "series == '4.2'"
    max_percent: 100
    batch_size: 50
    batch_interval: 15m
gates:
  boot_failure_rate_max: 0.01
  safety_stop_rate_delta_max: 0.0   # any statistically significant increase halts
  crash_loop_rate_max: 0.005
  mission_success_rate_min_delta: -0.01
on_gate_failure: halt_and_rollback
offline_robots: queue_until_online
```

**Sizing rings with statistics.** If $n$ robots in a ring show zero failures, the approximate 95% upper confidence bound on the true per-robot failure probability is given by the rule of three:

$$p_{\text{upper}} \approx \frac{3}{n}$$

With $n = 30$ robots and zero failures, the failure rate could still be as high as about 10%. With $n = 300$ it is about 1%. A canary ring of two or three robots can catch a boot loop but cannot rule out a one-in-twenty regression. Ring sizing should reflect the failure rate you need to rule out, and the soak time should cover the duty cycle (shifts, charging cycles, rare mission types) in which the defect might appear.

#### Mitigation Without Firmware

When a full release is slow, reduce risk through controls that do not require new binaries:

- **Remote configuration** (lower speed limits, disable an optional behavior, tighten safety zones).
- **Feature flags / kill switches** designed in advance for risky features, signed and authenticated like firmware.
- **Operational controls**: restrict robots to certain zones, pause certain mission types, or revert to a previous map.
- **Network controls**: block a vulnerable service port or endpoint at the gateway or firewall.

Mitigations that weaken safety parameters must never be pushed remotely without safety approval. Configuration channels for safety-rated parameters deserve the same signing and review requirements as firmware.

#### Hotfixes and Safety Assurance

A change that touches a safety function, or could interfere with one, generally requires re-assessment under the machine's safety case. Applicable standards depend on machine type and region. Examples include IEC 61508 and ISO 13849-1 for safety-related control systems, ISO 10218 for industrial robots, ISO 3691-4 for driverless industrial trucks, and ANSI/RIA R15.08 for industrial mobile robots. The EU Machinery Regulation 2023/1230 (applicable from January 2027) also bears on software changes that affect safety. Consult your safety engineers and legal counsel for scope.

Practical techniques that keep hotfixes fast *and* safe:

- **Safety partitioning.** Keep safety-rated functions in an isolated, rarely changed component with a defined interface. Most hotfixes then provably do not touch it.
- **Change impact analysis.** Maintain a traceability matrix so a changed file maps quickly to affected safety requirements.
- **Pre-approved change classes.** For example, a documented class "non-safety dependency patch with unchanged safety partition" may follow an abbreviated review.
- **Safety-relevant parameter signing.** Verify at boot that safety parameters match an approved, signed set.

---

### Security Maintenance

#### Vulnerability Management Loop

1. **Inventory.** Generate an SBOM per release (for example in SPDX or CycloneDX format), covering OS packages, containers, ROS packages, third-party libraries, and vendor binaries.
2. **Monitor.** Match SBOM components against vulnerability feeds (NVD, distribution security trackers, upstream advisories, vendor bulletins, CISA KEV).
3. **Triage.** Determine whether the vulnerable code is present and reachable, and what the actual exploitability is on a robot (network exposure, privileges, physical access). Record the result as a **VEX** statement so downstream users know which scanner findings are not exploitable.
4. **Fix or mitigate.** Update the dependency, backport the patch, or apply a compensating control.
5. **Release and communicate.** Ship the patch and publish an advisory with affected versions, fixed versions, severity, and workarounds.
6. **Verify.** Confirm fleet adoption and exposure reduction.

An illustrative patch-timeline policy, which should be adapted to contractual and regulatory obligations:

| Condition | Target time to patch available | Target time to fleet deployment |
| --- | --- | --- |
| Actively exploited, or on the KEV catalog, and reachable | 24 to 72 hours (or mitigation immediately) | 7 days |
| Critical (for example CVSS ≥ 9.0), reachable | 7 days | 30 days |
| High (7.0 to 8.9), reachable | 30 days | 60 days |
| Medium and low | Next scheduled patch release | Next scheduled maintenance window |
| Not reachable / not exploitable (documented via VEX) | Track, patch opportunistically | n/a |

CVSS alone is a poor prioritizer for robots. A "critical" flaw in a library never invoked is less urgent than a medium flaw in an exposed fleet-facing service. Combine severity, exploit evidence (KEV, EPSS), exposure, and the safety impact of a compromise.

#### Disclosure and Response

- Provide a public **vulnerability reporting channel** (for example a `security.txt` file and a security contact address) and a coordinated disclosure policy. ISO/IEC 29147 and ISO/IEC 30111 describe vulnerability disclosure and handling processes.
- Operate a PSIRT function with defined roles, an internal tracker, and advisory templates.
- Maintain a secure development lifecycle. IEC 62443-4-1 (secure product development) and IEC 62443-2-3 (patch management in industrial automation) are commonly referenced in industrial settings. NIST SSDF is a widely used framework in software supply chain contexts.

#### Regulatory Drivers

Cybersecurity regulation increasingly turns maintenance from a good practice into an obligation. For example, the EU Cyber Resilience Act (CRA) requires manufacturers of products with digital elements to handle vulnerabilities and provide security updates for a defined support period (generally at least five years unless the product is expected to be used for a shorter time), and introduces vulnerability and incident reporting duties. Reporting obligations begin earlier than the main obligations (reporting from September 2026, the bulk of requirements from December 2027, based on the regulation's published timeline). Scope, exemptions, and dates should be confirmed with counsel for your product and market. The practical consequence for engineering is to *record a support period per product*, keep SBOMs, and prove that security updates can actually reach deployed units.

---

### Managing Upstream and Third-Party Lifecycles

A robot's effective support window is bounded by the shortest lifecycle among its dependencies: the OS, the kernel, the robotics middleware, the container runtime, the vendor BSP, and key libraries.

#### Example: ROS 2 Distribution Cadence

ROS 2 publishes a new distribution every May 23rd. Distributions released in even-numbered years are LTS releases, and those in odd-numbered years are shorter-lived releases supported for roughly one and a half years. Each distribution is supported on one Ubuntu LTS. Based on current published schedules, the support horizons are:

- Humble Hawksbill, released 23 May 2022, ends support on 31 May 2027. [endoflife](https://endoflife.date/ros-2)
- Jazzy Jalisco, released 23 May 2024, ends support on 31 May 2029. [endoflife](https://endoflife.date/ros-2)
- Kilted Kaiju, released 23 May 2025, ends support on 31 December 2026. [endoflife](https://endoflife.date/ros-2)
- Lyrical Luth was released in May 2026 as the current LTS distribution. [Inference] Following the established five-year pattern for LTS distributions, its end of life would fall around May 2031, but the exact date should be confirmed on the official ROS 2 release page (REP 2000).

A product that ships on a non-LTS distribution, or on an LTS that is already two years into its life, inherits a short upstream support window. When choosing the base for a new robot generation, select the newest LTS distribution and OS pairing whose remaining support comfortably exceeds your own committed support period, or plan how you will maintain it yourself.

#### Typical Lifecycle Sources to Track

| Layer | What to track | Notes |
| --- | --- | --- |
| **Middleware** | ROS 2 distribution EOL, DDS vendor releases | Distribution-level EOL stops upstream package fixes and build farm support |
| **OS** | Ubuntu LTS standard support (5 years) and paid extended security maintenance, Debian LTS, Yocto LTS releases | Extended offerings can lengthen security coverage but typically do not provide new feature support |
| **Kernel** | Upstream LTS kernel series, real-time patch sets, industrial-grade long-term kernel initiatives | Vendor BSP kernels often lag upstream significantly |
| **Vendor BSP / SDK** | GPU/SoC vendor SDK releases and support windows | Frequently the real bottleneck, because the BSP pins a kernel and drivers |
| **Containers** | Base image lifecycle, runtime versions | Rebuild images regularly, since image age equals unpatched CVEs |
| **Libraries** | Upstream maintainer activity, advisories | Abandoned dependencies need replacement or an internal fork |

The exact support lengths and dates differ across vendors and change over time. Treat any table of dates as a snapshot, and automate checks against official sources or lifecycle aggregators.

#### Strategies for Dependencies That Reach EOL

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| **Roll forward** | Migrate to a supported release | Highest long-term health, but requires re-validation of the full stack |
| **Buy extended support** | Commercial ESM or vendor extended maintenance | Fast, but security-only, finite, and costs recur |
| **Carry patches** | Maintain a patch queue (for example `quilt` or a rebased Git series) on the frozen version | Full control, but accumulating cost and security-expertise burden |
| **Isolate and compensate** | Sandbox the unsupported component, reduce exposure, restrict networks | Reduces risk without removing it. Not a permanent solution |
| **Replace the component** | Swap the library or subsystem | Large one-time cost, may unlock future savings |

**Fork discipline.** When carrying patches against upstream code, keep the carried delta small, upstream your fixes whenever possible, record each patch's reason and removal condition ("drop when upstream version ≥ X"), and review the carry list on a regular schedule. An unreviewed carry list is how organizations end up maintaining accidental forks.

**Migration lead time.** Start migration planning well before the upstream EOL date. An illustrative rule of thumb is to begin 12 to 18 months before EOL, since stack migration for a robot (OS, middleware, drivers, validation, safety re-assessment, fleet rollout) rarely completes in a few months.

---

### Fleet Heterogeneity and Upgrade Paths

#### Version Skew and Update Constraints

A multi-year fleet runs many versions concurrently. Control-plane services must understand all supported robot versions, and robots must tolerate controlled skew relative to the control plane. Policies commonly adopted:

- **N, N-1, N-2 compatibility:** the fleet manager supports the current and two prior major or minor series.
- **Supported update paths:** direct upgrades are only supported between specified versions. Others must pass through a **bridge release** that performs data migrations. Example: `2.8.4 → 3.4.9 → 4.2.3 → 5.0.2`.
- **Expand and contract migrations:** to change a persisted schema safely across versions, first release code that can read both old and new formats (expand), later release code that writes only the new format (contract), and only afterward remove old-format support.

Computing a valid path can be modeled as a shortest-path problem over a directed graph of permitted upgrades:

**Example**

```python
from collections import deque

UPGRADES = {
    "2.8.4": ["3.4.9"],
    "3.1.0": ["3.4.9"],
    "3.4.9": ["4.2.3"],
    "4.0.5": ["4.2.3"],
    "4.2.3": ["4.2.11", "5.0.2"],
    "4.2.11": ["5.0.2"],
}

def upgrade_path(src: str, dst: str) -> list[str] | None:
    queue = deque([[src]])
    seen = {src}
    while queue:
        path = queue.popleft()
        node = path[-1]
        if node == dst:
            return path
        for nxt in UPGRADES.get(node, []):
            if nxt not in seen:
                seen.add(nxt)
                queue.append(path + [nxt])
    return None

print(upgrade_path("2.8.4", "5.0.2"))
```

**Output**



```
['2.8.4', '3.4.9', '4.2.3', '5.0.2']
```

Breadth-first search returns the path with the fewest hops. In production, weight the edges by migration risk and downtime, and test every edge in the graph in CI.

#### Reaching Offline and Long-Tail Robots

Fleet adoption of a patch rarely follows a clean curve. A logistic model with a long tail describes the typical shape:

$$F(t) = \frac{1}{1 + e^{-k\,(t - t_{50})}}$$

where $F(t)$ is the fraction of reachable robots patched by time $t$, $t_{50}$ is when half are patched, and $k$ controls steepness. The time to reach coverage fraction $q$ is:

$$t_q = t_{50} + \frac{1}{k}\ln\frac{q}{1-q}$$

The expected exposure (unpatched robot-time) across $N$ robots is:

$$\text{Exposure} = N \int_{0}^{\infty} \bigl(1 - F(t)\bigr)\,dt$$

and the vendor-side latency from discovery to start of rollout is:

$$T_{\text{exposure}} = T_{\text{detect}} + T_{\text{triage}} + T_{\text{fix}} + T_{\text{validate}} + T_{\text{rollout}}$$

The logistic model describes reachable robots. Robots that are stored, broken, or on isolated networks never appear in $F(t)$, so they form a **long tail** governed by operational processes (customer outreach, maintenance visits, quarantine of stale devices) rather than by tooling alone. Track the long tail explicitly, for example "robots not seen online in 60 days", and treat it as a risk register.

Operational measures for the long tail:

- Allow robots to pick up the *latest* applicable update upon reconnect rather than replaying every historical campaign.
- Require a **minimum supported version** to join the fleet network, with a quarantine or remediation network for stale units.
- Keep update packages for old versions available, along with bridge releases, for as long as those versions are supported.

---

### Long-Lived Fleet Hazards

Time passes in ways software teams rarely rehearse. These issues commonly surface years after a design is finished.

#### Certificate and Key Expiry

- **Device certificates and trust anchors expire.** A robot that is powered off for longer than the validity of its short-lived credentials may be unable to authenticate or fetch updates. Design renewal windows and offline-recovery paths (for example, a recovery mode with a long-lived onboarding credential and technician approval).
- **Update-signing key rotation.** Use a framework that supports key rotation and compromise recovery in the update metadata. The Update Framework (TUF), and its automotive adaptation Uptane, define roles, thresholds, and metadata expiry for this purpose. A robot offline for a long time must still be able to validate a *chain of root rotations* to reach current metadata, so design metadata expiry and root-rotation overlap around your longest plausible offline period.
- **Overlap trust anchors.** Ship the next root or intermediate certificate in advance, so rotation never depends on a robot being online at a specific moment.
- **Final-release trust extension.** An EOL release should extend certificate lifetimes or enable a local-only operation mode so a retired product does not become inoperable the day a certificate lapses.

#### Time and Clocks

- **The Year 2038 problem.** A signed 32-bit `time_t` overflows on 19 January 2038. A robot shipped in 2026 and supported for 12 years will run into it. Verify that the OS, libc, filesystems, databases, and custom code use 64-bit time.
- **RTC battery failure.** A dead real-time clock battery resets the clock to a default epoch, which breaks certificate validation (certificates appear "not yet valid"). Mitigations include a build-time floor on the clock, secure time synchronization, and a certificate-validation fallback that is limited to the time-sync bootstrap.
- **GNSS week rollover** and leap-second handling can affect localization and logging in systems that use satellite time.

#### Persisted Data and Formats

Maps, calibration files, mission databases, parameter sets, and logs outlive the code that wrote them. Maintain explicit schema versions, forward and backward readers within the support window, and migration tools that are reversible or preceded by a snapshot. For recorded data (for example rosbag files), keep readers for archived storage formats available. A new storage plugin or serialization format should come with a conversion tool and a long deprecation window.

---

### Hardware Obsolescence

Hardware lifetimes are set by the suppliers of processors, sensors, motor drives, batteries, and displays. Supplier EOL notices (PCNs) can arrive with as little as 6 to 12 months of warning.

#### Managing Component Lifecycles

- **Bill-of-materials (BOM) lifecycle monitoring**: track each component's status (active, not recommended for new designs, last-time-buy, obsolete).
- **Qualified alternates**: pre-qualify second sources for critical parts and keep drivers and calibration procedures for both.
- **Last-time buy**: for parts without alternates, estimate lifetime demand and buy before the deadline.
- **Hardware abstraction layers**: isolate drivers behind stable interfaces so sensor or compute swaps do not ripple through applications.
- **Hardware revision policy**: tie each hardware revision to a set of supported software series in the support matrix (see the YAML above), so engineers know which revisions each branch must still support.
- **Retained reference units**: keep working units of each hardware revision for reproduction, HIL testing, and validating late fixes.

#### Spares Planning

Failures in a large fleet are approximately a Poisson process when the failure rate is roughly constant. For a fleet of $N$ units, each operating $h$ hours over the planning horizon with mean time between failures $\text{MTBF}$, the expected number of failures is:

$$\lambda = \frac{N\,h}{\text{MTBF}}$$

The number of spares $s$ needed to meet a target service level $\alpha$ satisfies:

$$P(X \le s) = \sum_{i=0}^{s} \frac{e^{-\lambda}\lambda^{i}}{i!} \ge \alpha$$

For large $\lambda$, a normal approximation gives $s \approx \lambda + z_{\alpha}\sqrt{\lambda}$.

**Example**

```python
import math

def poisson_cdf(k: int, lam: float) -> float:
    # Iterative form avoids overflow from large factorials
    term = math.exp(-lam)
    total = term
    for i in range(1, k + 1):
        term *= lam / i
        total += term
    return total

def spares_needed(fleet: int, hours_each: float, mtbf_h: float, target: float = 0.95):
    lam = fleet * hours_each / mtbf_h
    k = 0
    while poisson_cdf(k, lam) < target:
        k += 1
    return k, lam

spares, lam = spares_needed(fleet=400, hours_each=30_000, mtbf_h=80_000, target=0.95)
print(f"expected failures = {lam:.0f}, spares for 95% coverage = {spares}")
```

**Output**

Approximately `expected failures = 150`, and a stock level near 170 spares (consistent with $150 + 1.645\sqrt{150} \approx 170$). Exact results depend on the computation.

[Inference] The constant-failure-rate assumption underlying this model is reasonable for the "useful life" portion of a component's life but not for infant mortality or wear-out. Motors, bearings, batteries, and flash storage show increasing failure rates with age, so late-life demand will usually exceed the estimate. Treat the result as a lower baseline and refine it with fleet failure data.

Consumables such as batteries and flash storage often limit product life more than electronics do. Track state of health and write endurance, and plan replacement programs rather than relying on spares alone.

---

### Build Reproducibility and Archival

The ability to rebuild a ten-year-old release, with a one-line security fix, is the foundation of LTM. Build environments rot quickly: package repositories are pruned, container base images disappear, and old compilers stop running on new hosts.

- **Pin everything.** Lock dependency versions and hashes. Reference container images by digest, never by a floating tag.
- **Archive build inputs.** Mirror source tarballs, package repositories, and toolchains into storage you control. Cache the dependency set used for each released version.
- **Archive build environments.** Preserve builder images or VM images for each release series, together with the commands that run them.
- **Prefer reproducible builds.** Verify that two independent builds of the same source produce bit-identical (or at least normalized-identical) artifacts, then store the digest with the release record.
- **Retain release records.** Keep source tags, SBOMs, test reports, safety approvals, signing metadata, and advisories for every release for the whole support period plus the legal retention period.
- **Protect signing keys long-term.** Keep keys in HSMs or KMS, document the key ceremony, and ensure that the people and processes to use the key will still exist in a decade.
- **Track license obligations.** Distribution of open-source code can carry obligations (for example, offering corresponding source) that outlast the support period. Keep source archives and licensing records accordingly, and confirm the scope with counsel.
- **Keep the test rigs.** Archive HIL fixtures, simulator versions, and test data used to qualify each series.

---

### End of Life

#### EOL Policy and Phases

An orderly EOL proceeds through defined, communicated stages:

| Stage | Description | Typical actions |
| --- | --- | --- |
| **1. Announcement** | Publish the EOL date and migration options | Notices to customers, in-product banners, update of the support matrix |
| **2. End of sale** | Stop selling the product or series | Last-time buy of spares, publish spares availability |
| **3. Feature freeze / maintenance only** | Only fixes continue | Reduced release cadence, security and critical fixes |
| **4. End of standard support** | Support limited to extended or contractual terms | Offer migration incentives, extended support for those who need it |
| **5. End of life** | No fixes or support | Final release, shutdown of dependent cloud services, change of fleet status to "unsupported" |
| **6. Decommission** | Units retired, data handled, credentials revoked | Secure wipe, recycling, record retention |

An illustrative timeline is to announce at least 12 months before EOL (longer for safety-critical or regulated customers), with reminders at 6 months, 3 months, 1 month, and 1 week. Contractual terms and regulations can set longer minimums.

#### Communication

An EOL notice should state, plainly and early: the affected products, versions, and hardware revisions; the exact dates for each stage; what will stop working and when; what the customer should do (migrate, upgrade hardware, buy extended support); where to get help; and how data and credentials will be handled. Deliver it by several channels (email, customer portal, in-product notices on the robot or fleet dashboard, account manager outreach) and track acknowledgment for key accounts. Use fleet telemetry to identify who is still running the affected version and prioritize outreach.

#### The Final Release

The last release for an EOL series should leave the product in the safest possible long-term state:

- **Fix known critical defects** and apply the latest security fixes.
- **Extend or remove time-bombs:** certificate lifetimes, license keys, or update-signing metadata whose expiry would brick or silently degrade the product after EOL.
- **Provide an offline or local-only mode** if cloud services will be retired, so robots can keep operating without them.
- **Disable features that require retired services** cleanly, with clear messages instead of retry storms.
- **Provide export tools** for maps, calibration, mission data, and configuration, in documented formats.
- **Publish the final documentation**, including known issues and operating limits.
- **Mark the build** so the fleet manager and dashboards identify the unit as unsupported.

Avoid designs that disable robots remotely at EOL ("kill switches"). They create safety, trust, legal, and customer-relations risk. If any such mechanism is required by contract, make it explicit, safe (controlled stop only), and approved.

#### Sunsetting Cloud APIs and Services

Retire services gradually and observably. HTTP offers standard signals: the `Sunset` header (RFC 8594) announces when a resource will become unavailable, and the `Deprecation` header (RFC 9745) signals that a resource is deprecated. Combine headers with **brownouts**, which are scheduled short outages that reveal unmigrated clients before the final shutdown.

**Example**

```python
from datetime import datetime, timezone
from email.utils import format_datetime
from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

app = FastAPI()
UTC = timezone.utc

SUNSET = datetime(2027, 6, 30, tzinfo=UTC)
BROWNOUTS = [
    (datetime(2027, 3, 2, 14, tzinfo=UTC), datetime(2027, 3, 2, 15, tzinfo=UTC)),
    (datetime(2027, 4, 6, 14, tzinfo=UTC), datetime(2027, 4, 6, 18, tzinfo=UTC)),
]
MIGRATION_DOC = "https://docs.example.com/migrate-to-v2"

@app.middleware("http")
async def api_v1_sunset(request: Request, call_next):
    if not request.url.path.startswith("/api/v1/"):
        return await call_next(request)

    now = datetime.now(UTC)
    link = f'<{MIGRATION_DOC}>; rel="deprecation"'

    if now >= SUNSET:
        return JSONResponse({"error": "api_v1_retired", "migrate": MIGRATION_DOC},
                            status_code=410, headers={"Link": link})
    if any(start <= now < end for start, end in BROWNOUTS):
        return JSONResponse({"error": "scheduled_brownout", "migrate": MIGRATION_DOC},
                            status_code=503, headers={"Retry-After": "3600", "Link": link})

    response = await call_next(request)
    response.headers["Sunset"] = format_datetime(SUNSET, usegmt=True)
    response.headers["Deprecation"] = "@1767225600"   # RFC 9745 date: 2026-01-01T00:00:00Z
    response.headers["Link"] = link
    return response
```

Robot-side clients must handle `410 Gone` and `503` gracefully, with exponential backoff and jitter, a "degraded: cloud service retired" status, and no crash loops. Log and count requests to deprecated endpoints, grouped by firmware version, so you know which fleet segments are still dependent.

#### Customer Options at EOL

- **Migrate** to a supported series (software upgrade) or hardware generation (trade-in, retrofit).
- **Extended support** under contract, with a defined scope and finite term.
- **Self-support**: provide documentation, source access, or tooling where licensing allows, for customers who accept risk.
- **Third-party maintenance transfer**: license or hand off maintenance to a partner.
- **Controlled retirement**: decommission the units responsibly.

#### Decommissioning Checklist

1. **Credential revocation.** Revoke or retire device certificates, API tokens, and VPN credentials. Remove the device from the fleet registry or mark it retired.
2. **Data handling.** Export customer data on request, then sanitize storage. NIST SP 800-88 gives guidance on media sanitization methods (clear, purge, destroy). For encrypted storage, destroying the keys can be an efficient sanitization approach when the encryption was correctly implemented. Confirm applicability with your security team.
3. **Cloud cleanup.** Delete or archive per-device records, queues, and storage according to retention rules. Cancel dependent third-party services and licenses.
4. **Physical disposal.** Follow waste-electronics and battery regulations in the relevant jurisdiction (for example WEEE-type rules). Lithium batteries have specific transport and recycling requirements.
5. **Records.** Keep release records, safety documentation, incident history, and support-period evidence for the legally required retention period.
6. **Security closure.** Remove the retired series from vulnerability scanning scopes only after confirming no deployed units remain reachable. Publish a final advisory that states the product is no longer receiving fixes.
7. **Post-EOL review.** Record lessons learned, including the actual cost of the final support years, to improve the next support policy.

#### Handling EOL Units That Remain in Service

Some units will keep running past EOL. Reduce their risk:

- Isolate them on restricted network segments with no inbound exposure, and place a gateway or firewall in front.
- Remove or disable unneeded services, and rotate any remaining shared secrets.
- Monitor them with the same telemetry and alerting, and flag them distinctly on dashboards.
- Inform customers in writing of the residual risk and that the vendor does not provide fixes. Where agreed, extend a limited paid support offering.

---

### Metrics and Governance

| Metric | Why it matters |
| --- | --- |
| Percentage of fleet on supported series | Direct measure of fleet health and legal exposure |
| Median and p95 time from advisory to fleet-wide patch | Quantifies $T_{\text{exposure}}$ |
| Backport lead time (fix on `main` to fix on every supported branch) | Detects branch maintenance bottlenecks |
| Number of concurrently supported branches | Drives maintenance cost |
| Hotfix frequency and change failure rate | Indicates upstream quality and the safety of the expedited path |
| Percentage of hotfixes with a regression | Tests whether "minimal change" is practiced |
| Robots not seen online for more than $d$ days | Size of the long tail |
| Age of oldest dependency / base image | Leading indicator of vulnerability exposure |
| Components within 12 months of EOL | Migration backlog |
| Spares coverage per critical component | Hardware sustainability |

**Governance roles**

| Role | Responsibility |
| --- | --- |
| **Release manager** | Owns branches, release calendar, and the hotfix process |
| **Maintenance lead** | Owns LTS branches, backports, and test infrastructure |
| **PSIRT lead** | Owns vulnerability intake, triage, advisories, and disclosure |
| **Safety officer / safety engineer** | Approves changes affecting safety functions and parameter sets |
| **Product manager** | Owns the support policy and EOL communications |
| **Fleet operations** | Owns rollouts, long-tail remediation, and decommissioning |
| **Legal / compliance** | Owns regulatory duties, contracts, and retention |

Review the support matrix on a fixed cadence (for example quarterly), and require explicit approval for any decision to add a supported branch or extend a lifetime, since each carries multi-year cost.

---

### Common Pitfalls

- **Open-ended support promises.** Without defined dates, scope, and conditions, the support burden grows without a ceiling.
- **Too many concurrent branches.** Each additional branch multiplies backport, test, and security-tracking costs.
- **Fixing only on the release branch.** The fix disappears when customers upgrade, producing regressions across versions.
- **Hotfixes that skip testing.** A rushed, untested fix often creates a second incident. Define the shortened gate set beforehand.
- **Hotfix scope creep.** Bundling refactors or unrelated changes into an emergency patch raises risk and obscures root cause.
- **Pushing to the whole fleet at once.** There is no way to stop a bad hotfix after it lands everywhere. Always use rings and abort criteria.
- **Weakening safety parameters as a "quick mitigation".** Safety-relevant changes need safety approval, even in an emergency.
- **Forgetting that the build is part of the product.** If the toolchain cannot be recreated, security fixes cannot be built.
- **Dependency lifecycles ignored at design time.** Choosing a short-lived OS or middleware base commits you to an expensive migration or an unsupported product.
- **Certificate and time-bomb expiry.** Long-lived fleets fail on expired credentials, dead RTC batteries, and 32-bit time overflows.
- **Update paths that cannot be tested.** Supporting arbitrary version jumps without test coverage leaves large parts of the fleet un-updatable.
- **Control-plane drift.** Cloud services that drop compatibility with old robot versions strand customers earlier than the published policy.
- **Ignoring the long tail.** Robots that are offline or stored escape every campaign and re-enter service vulnerable.
- **Surprise EOL.** Short notice damages customer trust and can violate contracts.
- **Remote deactivation at EOL.** Bricking units creates safety, legal, and reputational risk.
- **No data or credential closure.** Retired robots with live certificates or unwiped storage remain an attack surface and a privacy liability.

---

### Implementation Checklist

- [ ] Published support policy with dates, scope, response targets, and conditions per series and hardware revision.
- [ ] Machine-readable support matrix feeding fleet dashboards and CI.
- [ ] Trunk plus release branch model, with an upstream-first rule enforced in review.
- [ ] Backport tooling and an automated check for "which branches still need this fix".
- [ ] Defined hotfix severity criteria, hotfix test profile, and approval chain including safety review.
- [ ] Signed, reproducible builds with SBOMs for every release.
- [ ] Staged rollout with automatic abort, rings sized by the failure rate they must rule out.
- [ ] Pre-built mitigation levers (remote configuration, kill switches, network controls) for emergencies.
- [ ] Vulnerability management loop with SBOM matching, VEX statements, and patch-time targets.
- [ ] Public vulnerability reporting channel, advisory templates, and a PSIRT process.
- [ ] Lifecycle tracking for OS, middleware, kernel, BSP, containers, and libraries, with migration planning started 12 to 18 months before upstream EOL.
- [ ] Tested upgrade paths, including bridge releases, for every supported predecessor version.
- [ ] Offline-safe certificate, key rotation, and time handling design, including 64-bit time and RTC failure behavior.
- [ ] Hardware lifecycle monitoring, qualified alternates, last-time-buy decisions, and spares planning.
- [ ] Archived build environments, dependency mirrors, test rigs, and release records.
- [ ] EOL playbook with announcement timeline, final-release contents, cloud sunset plan, and customer options.
- [ ] Decommissioning procedure covering credential revocation, data sanitization, physical disposal, and record retention.
- [ ] Metrics dashboard and a scheduled review of the support matrix.

**Conclusion**

Long term maintenance, hotfixes, and EOL management are a single lifecycle discipline: the product is promised to work safely for a defined period, and engineering must keep that promise as software, hardware, and threats change underneath it. This works when the support policy is explicit and machine-readable, branches are few and fixed upstream-first, hotfixes follow a pre-agreed shortened path that never skips safety and never skips staged rollout, and upstream and hardware lifecycles are tracked well enough to plan migrations years ahead. It also depends on the long-lived details: reproducible builds that still work in a decade, certificates and clocks that survive long offline periods, upgrade paths that are tested, and an EOL process that gives customers time, tools, and a safe end state rather than a surprise.

**Related Topics**

- Staged (canary) rollouts, health gates, and automated rollback for OTA updates
- A/B partition schemes and bootloader fallback for safe updates
- Software supply chain security: SBOMs, VEX, provenance, and signing (SLSA, in-toto, Sigstore)
- Secure update frameworks: TUF and Uptane metadata, key rotation, and compromise recovery
- Vulnerability management and prioritization: CVSS, EPSS, and the KEV catalog
- Functional safety change management and impact analysis for software updates
- Cybersecurity regulation for connected machinery and products with digital elements
- Reproducible builds and long-term build environment archival
- Yocto, Debian, and Ubuntu long-term support models and extended security maintenance
- ROS 2 distribution lifecycle planning and migration strategy
- Hardware obsolescence management and last-time-buy planning
- API deprecation and sunset practices for fleet cloud services
- Backup and disaster recovery for fleet data and identity
- Secure device decommissioning and data sanitization (NIST SP 800-88)