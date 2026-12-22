## Working with Third Party and Open Source Code


### Definition and Scope

**Third-party code** is any code your team did not write and does not fully control: open-source libraries, commercial SDKs, vendor drivers, firmware blobs, middleware, container base images, code-generation outputs, and snippets copied from documentation or forums. **Open-source software (OSS)** is the subset distributed under a license that grants rights to use, study, modify, and redistribute the source, subject to the license's conditions.

Most robotics and automation products are mostly third-party code by volume. A typical mobile-robot stack includes an operating system, a middleware distribution (for example ROS 2), a real-time kernel patch or vendor BSP, motion-planning and perception libraries, numerical packages, serialization and networking libraries, machine-learning runtimes, and vendor drivers for cameras, lidars, grippers, and drives. Every one of these is a dependency you inherit *and* a supply chain you must manage.

Robotics amplifies the usual concerns:

- **Long lifecycles:** deployed cells and fleets run for 10–20 years, while upstream projects, distributions, and vendors come and go.
- **Hardware coupling:** vendor SDKs and binary drivers may exist for only one OS version, compiler, or CPU architecture.
- **Safety and certification:** third-party code inside a safety function may need qualification evidence that the original authors never produced.
- **Offline and air-gapped sites:** deployments may be unable to fetch packages at install time, so dependencies must be mirrored and reproducible.
- **Real-time constraints:** a library that allocates memory or takes locks unpredictably can break a control loop.
- **Regulatory and customer scrutiny:** customers increasingly ask for a software bill of materials and evidence of vulnerability handling.

### Categories of Third-Party Code

| Category | Examples | Typical Concerns |
| --- | --- | --- |
| **Permissively licensed OSS** | Eigen (MPL-2.0), Boost (BSL-1.0), spdlog (MIT), ROS 2 core (Apache-2.0) | Attribution, notice files, patent terms |
| **Copyleft OSS** | Linux kernel (GPL-2.0), Qt open-source edition (LGPL/GPL), some SLAM systems (GPL) | Source-disclosure obligations, linking rules |
| **Commercial SDKs** | Vendor robot-arm SDK, machine-vision runtimes | Redistribution terms, support windows, closed binaries |
| **Vendor drivers and firmware** | Camera and lidar drivers, fieldbus stacks | ABI stability, supported platforms, update paths |
| **Generated code** | Protobuf, IDL and message stubs, code from model-based design tools | Generator versions, license of generated output |
| **Container and OS images** | Ubuntu, Debian, vendor base images | Transitive packages, patch cadence |
| **Copied snippets** | Stack Overflow answers, blog samples | Unknown or incompatible license, no update path |
| **Pre-trained models and datasets** | Vision models, grasp datasets | Model and data licenses, provenance, usage restrictions |

### Build, Adopt, or Buy

Adopting a dependency is a decision with a lifetime cost, not a free shortcut. A first-order model of the total cost of ownership is

$$TCO = C_{eval} + C_{integ} + \sum_{t=1}^{T}\left(C_{maint,t} + C_{sec,t} + C_{upg,t}\right) + C_{exit}$$

where $C_{eval}$ is evaluation effort, $C_{integ}$ is integration effort, $C_{maint,t}$ is ongoing maintenance in period $t$, $C_{sec,t}$ is vulnerability response, $C_{upg,t}$ is upgrade effort, and $C_{exit}$ is the cost of replacing the dependency later. Compare it to the cost of building the capability in-house, including that code's own maintenance. [Inference] Teams often underestimate $C_{upg}$ and $C_{exit}$, which is why isolating a dependency behind an interface (see the adapter pattern below) tends to pay off.

**Guidelines**

- **Adopt** when the capability is not your differentiator, the project is healthy, and the license fits.
- **Build** when the capability is core to your product, the dependency is much larger than the need, or no candidate meets safety or real-time requirements.
- **Buy** when you need support contracts, indemnification, certification evidence, or guaranteed long-term availability.
- **Copy a small function** only if the license permits it, you record the origin, and it is genuinely small. Otherwise depend on the package.

### Evaluating a Dependency

Evaluate before adopting, using explicit and repeatable criteria.

| Dimension | Questions |
| --- | --- |
| **Fit** | Does it solve the actual problem? Is the API stable and pleasant to wrap? |
| **License** | Is the license compatible with distribution model and other dependencies? |
| **Maintenance health** | Recent releases, response to issues, number of active maintainers, roadmap |
| **Adoption** | Used by comparable projects? Community size, documentation quality |
| **Security posture** | Vulnerability history, disclosure policy, signed releases, CI, fuzzing |
| **Quality** | Test suite, coverage, static-analysis cleanliness, code readability |
| **Technical constraints** | Real-time suitability, memory behavior, platform and compiler support |
| **Transitive footprint** | How many further dependencies does it drag in, and how healthy are they? |
| **Governance** | Foundation-backed or single maintainer? Is a relicensing change plausible? |
| **Exit cost** | How deeply would it spread through your code? Are there alternatives? |

A weighted scoring model makes the trade-offs explicit:

$$S = \sum_{i=1}^{n} w_i\, s_i, \qquad \sum_{i=1}^{n} w_i = 1$$

where $s_i$ is a 1–5 score per dimension and $w_i$ is the weight reflecting your project's priorities (for example, weighting license and security higher for a commercial product). Use hard gates in addition to the score: a license conflict or an unpatched critical vulnerability should disqualify a candidate regardless of its total.

**Bus factor** is the smallest number of contributors whose departure would stall a project. A dependency with a bus factor of one is a concentrated risk, and the xz-utils compromise disclosed in 2024 (CVE-2024-3094) showed that overloaded solo maintainers can also become an attack path. Recent-activity signals such as commit frequency are useful but imperfect. A quiet project may simply be finished and stable.

#### Dependency Adoption Gates

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Dependency Adoption Gates (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Dependency Adoption Gates (svg_diagram)</text>
<rect x="20" y="70" width="125" height="70" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="82" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">1. Need</text>
<text x="82" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Build, adopt, or buy</text>
<rect x="165" y="70" width="125" height="70" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="227" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">2. License gate</text>
<text x="227" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Allow-list check</text>
<rect x="310" y="70" width="125" height="70" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="372" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">3. Security gate</text>
<text x="372" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Advisories, provenance</text>
<rect x="455" y="70" width="125" height="70" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="517" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">4. Health gate</text>
<text x="517" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Maintenance, bus factor</text>
<rect x="600" y="70" width="125" height="70" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="662" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">5. Integrate</text>
<text x="662" y="117" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Wrap, pin, register</text>
<line x1="145" y1="105" x2="163" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="290" y1="105" x2="308" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="435" y1="105" x2="453" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="580" y1="105" x2="598" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<rect x="165" y="220" width="415" height="70" rx="8" fill="#ffffff" stroke="#444444" stroke-dasharray="6 4" />
<text x="372" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Failed gate: reject, choose an alternative,</text>
<text x="372" y="268" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">or record an approved exception with an owner</text>
<line x1="227" y1="140" x2="227" y2="218" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="372" y1="140" x2="372" y2="218" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="517" y1="140" x2="517" y2="218" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<text x="390" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Each gate can stop adoption; exceptions must be recorded, owned, and time-limited.</text>
</svg>

### Licensing

**Disclaimer:** this section is a general engineering overview and not legal advice. Have qualified counsel review licensing decisions, especially for commercial distribution.

#### License Families

| Family | Examples | Core Obligations | Typical Implication |
| --- | --- | --- | --- |
| **Permissive** | MIT, BSD-2/3-Clause, ISC | Retain copyright and license notice | Very flexible; usable in proprietary products |
| **Permissive with patent grant** | Apache-2.0 | Notice, state changes, include NOTICE file; patent license with termination clause | Common in robotics middleware; patent terms matter |
| **File-level weak copyleft** | MPL-2.0, EPL-2.0 | Modified files stay under the license and source for them must be available | Can be combined with proprietary code at file granularity |
| **Library-level weak copyleft** | LGPL-2.1, LGPL-3.0 | Modifications to the library shared; users must be able to relink or replace the library | Dynamic linking is the common compliance route; static linking needs extra care |
| **Strong copyleft** | GPL-2.0, GPL-3.0 | Derivative works distributed under the same license, with source | Affects how you link and distribute; GPL-3.0 adds anti-lock-down terms |
| **Network copyleft** | AGPL-3.0 | Source offer extends to users interacting over a network | Relevant for cloud and fleet-management services |
| **Source-available** | Business Source License, SSPL, some "community" licenses | Vary widely; often restrict commercial or competing use | Not necessarily OSS by the Open Source Definition; read carefully |
| **Non-code licenses** | Creative Commons, model and dataset licenses | Vary; some prohibit commercial use or impose usage restrictions | Applies to datasets and pre-trained models too |

#### Compatibility and Distribution Triggers

Obligations usually arise on **distribution**. Shipping a robot with software installed, delivering a container image, or providing a firmware update counts as distribution in many licensing analyses. Use purely inside your own organization is often treated differently, and hosted-service scenarios differ again (this is the gap that AGPL targets). The details depend on the license text and jurisdiction.

Points that regularly cause problems in robotics products:

- **Embedded devices and installation constraints:** GPL-3.0 includes provisions about users being able to install modified versions on consumer products. Whether they apply to a given device needs legal review.
- **Static vs. dynamic linking:** LGPL compliance is usually simpler with dynamic linking. Static linking into a proprietary binary requires supplying relinkable objects or another compliant mechanism.
- **License incompatibility:** for example, GPL-2.0-only code is generally understood not to be combinable with Apache-2.0 code in one distributed work, while GPL-3.0 and Apache-2.0 are generally understood to be compatible in one direction. Verify with counsel.
- **Transitive licenses:** a permissively licensed package can depend on a copyleft one.
- **Vendor SDK terms:** commercial SDKs often forbid redistribution, reverse engineering, or use with competing hardware.
- **Dual licensing and relicensing:** a project can change its license for future releases. Pin versions and monitor announcements for critical dependencies.
- **Unlicensed code:** code with no license is not open source by default. All rights are reserved by the author.

#### Practical Compliance Workflow

1. **Inventory** every component, including transitive and vendored ones, with name, version, source, and declared license.
2. **Classify** each license against an organization-approved allow-list, review-list, and deny-list.
3. **Resolve** unknown or ambiguous licenses by checking the source repository, package metadata, and file headers.
4. **Generate notices:** assemble copyright notices, license texts, and NOTICE files into a bundle shipped with the product.
5. **Track obligations:** source offers, relinking materials, attribution locations.
6. **Re-check on every dependency change,** automatically, in CI.

Use a machine-readable identifier for each license. **SPDX license identifiers** (for example `Apache-2.0`, `MIT`, `LGPL-3.0-or-later`) avoid ambiguity, and the `SPDX-License-Identifier:` file-header convention makes scanning reliable.

### Software Bill of Materials (SBOM)

An **SBOM** is a machine-readable inventory of components in a software product, with versions, suppliers, licenses, and relationships. Two widely used formats are **SPDX** (an ISO/IEC standard) and **CycloneDX** (an ECMA standard). Both are supported by common tooling. Exact version and standardization status may change, so verify against current specifications.

Uses of an SBOM:

- Answer "are we affected?" within minutes when a new vulnerability is announced
- Provide customers and regulators with component transparency
- Drive license compliance and notice generation
- Support end-of-life tracking and dependency-health reporting

An SBOM is only useful if it is **generated in CI from the actual build,** stored with each release artifact, and covers container layers and native libraries, not only language-level packages. Package-manager manifests alone tend to miss vendored code, statically linked libraries, and OS packages.

### Dependency Management Mechanics

#### Version Specification and Pinning

Most ecosystems use **semantic versioning** (`MAJOR.MINOR.PATCH`): major increments signal breaking changes, minor increments add backward-compatible features, and patch increments are backward-compatible fixes. In practice, projects vary in how faithfully they follow it, so a "minor" update can still break you. [Unverified] Treat semver as a communication convention rather than a guarantee.

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Floating ranges** (`>=1.2`) | Accept any newer version | Builds are not reproducible; upstream changes break you unexpectedly |
| **Compatible ranges** (`~=1.2.3`, `^1.2.3`) | Accept patch or minor updates within bounds | Some drift; reasonable for libraries |
| **Exact pins** (`==1.2.3`) | Fix a single version | Reproducible; requires deliberate updating |
| **Lock file with hashes** | Fix every transitive version and its content hash | Reproducible and tamper-evident; requires a refresh workflow |
| **Vendoring** | Copy dependency source into your repository | Full control and offline builds; you own patching and updates |
| **Private mirror** | Proxy that caches approved artifacts | Protects against upstream deletion and outages; adds infrastructure |

**Guideline:** *applications and robot images* should use fully pinned, hashed lock files for reproducible deployments. *Libraries* should declare compatible ranges so consumers can resolve them, and test against the range's boundaries.

| Ecosystem | Manifest | Lock / Pin Mechanism |
| --- | --- | --- |
| Python | `pyproject.toml`, `requirements.in` | `pip-compile` (pip-tools), `uv lock`, Poetry lock; `pip install --require-hashes` |
| C/C++ | `conanfile.txt`, `vcpkg.json`, CMake `FetchContent` | Conan lockfiles, vcpkg baselines, pinned commit hashes |
| ROS 2 | `package.xml` (rosdep keys) | `.repos` files with commit hashes, pinned distro and rosdistro snapshot |
| Rust | `Cargo.toml` | `Cargo.lock` |
| JavaScript | `package.json` | `package-lock.json`, `pnpm-lock.yaml` |
| Containers | Dockerfile `FROM` | Image digests (`@sha256:...`) rather than tags |
| OS packages | apt, apk | Snapshot repositories or pinned versions |

#### ROS 2 and Workspace Specifics

- **Distribution choice:** ROS 2 releases have defined support windows, and long-term-support releases are typically supported for around five years. Check the current distribution schedule and end-of-life dates before committing a product to one.
- **Declared dependencies:** list them in `package.xml` using the standard tags (`<depend>`, `<build_depend>`, `<exec_depend>`, `<test_depend>`), and resolve them with `rosdep`.
- **Source dependencies:** import external repositories with a `.repos` file processed by `vcs import`, pinned to commit hashes for reproducibility rather than to moving branches.
- **Overlays:** build patched or newer versions of upstream packages in an overlay workspace that sits on top of the base installation, keeping local patches visible and separable.
- **Binary vs. source:** distribution binaries are convenient and well-tested together, while source builds give control but shift responsibility for build and compatibility issues to you.

#### Vendoring, Forking, and Patching

| Option | When Appropriate | Cost |
| --- | --- | --- |
| **Depend on released package** | Default | Lowest maintenance |
| **Carry a patch set** (patch files applied at build time) | Small, temporary fixes awaiting upstream acceptance | Patches must be rebased on each update |
| **Vendor a pinned snapshot** | Offline builds, guaranteed availability, strict reproducibility | You track upstream security fixes manually |
| **Fork** | Upstream is abandoned or diverges from your needs | You become the maintainer; divergence grows over time |
| **Contribute upstream** | Fixes and features of general value | Review delay, but reduces long-term divergence |

**Fork guideline:** keep changes minimal, keep them on clearly named branches, document *why* the fork exists and what would let you rejoin upstream, and record the fork in the dependency register with an owner.

### Isolating Third-Party Code

Third-party APIs should not spread through your codebase. Wrap each significant dependency behind an interface you control (an **adapter** or **anti-corruption layer**). The benefits are direct: swapping the dependency touches one module, tests can use fakes, and vendor quirks (units, error models, threading) are translated to your conventions in one place.

```mermaid
flowchart LR
    A[Application logic] --> B[Domain interface: Gripper]
    B --> C[Adapter: VendorAGripper]
    B --> D[Adapter: VendorBGripper]
    B --> E[Fake: FakeGripper for tests]
    C --> F[Vendor A SDK]
    D --> G[Vendor B SDK]
```

**Example**

The interface uses the project's own types and units, and the adapter translates vendor conventions. The vendor SDK here (`vendorA::`) is hypothetical.

```cpp
// gripper.hpp: project-owned interface (no vendor types leak through)
#pragma once
#include <optional>
#include <string>

struct GripperStatus {
  double width_m;       // opening width in metres
  double force_n;       // grip force in newtons
  bool   fault;
};

class Gripper {
public:
  virtual ~Gripper() = default;
  [[nodiscard]] virtual bool open(double width_m) = 0;
  [[nodiscard]] virtual bool close(double force_n) = 0;
  [[nodiscard]] virtual std::optional<GripperStatus> status() = 0;
  virtual std::string last_error() const = 0;
};
```

```cpp
// vendor_a_gripper.cpp: the only file that includes the vendor SDK
#include "gripper.hpp"
#include <vendor_a/sdk.h>      // hypothetical vendor header

class VendorAGripper final : public Gripper {
public:
  explicit VendorAGripper(const std::string& address) {
    handle_ = vendorA_connect(address.c_str());       // hypothetical API
  }
  ~VendorAGripper() override { if (handle_) vendorA_disconnect(handle_); }

  bool open(double width_m) override {
    // vendor uses millimetres and returns 0 on success; translate here, once
    return vendorA_set_width_mm(handle_, width_m * 1000.0) == 0;
  }
  bool close(double force_n) override {
    return vendorA_grip(handle_, force_n) == 0;
  }
  std::optional<GripperStatus> status() override {
    vendorA_status_t s{};
    if (vendorA_get_status(handle_, &s) != 0) return std::nullopt;
    return GripperStatus{s.width_mm / 1000.0, s.force_n, s.error_flags != 0};
  }
  std::string last_error() const override { return vendorA_last_error(handle_); }

private:
  vendorA_handle_t handle_{nullptr};
};
```

```cpp
// fake_gripper.hpp: deterministic test double
class FakeGripper final : public Gripper {
public:
  bool open(double w) override { width_ = w; return !fail_; }
  bool close(double f) override { force_ = f; width_ = 0.0; return !fail_; }
  std::optional<GripperStatus> status() override {
    if (fail_) return std::nullopt;
    return GripperStatus{width_, force_, false};
  }
  std::string last_error() const override { return fail_ ? "injected fault" : ""; }
  void inject_failure(bool on) { fail_ = on; }
private:
  double width_{0.05}, force_{0.0};
  bool fail_{false};
};
```

**Key Points**

- Vendor units (millimetres) are converted at the boundary, so the rest of the code sees only SI units.
- Return values are marked `[[nodiscard]]`, so callers cannot ignore failure.
- The fake enables fault-injection tests for the application logic without hardware.
- Wrapping has a cost. Wrap dependencies that are likely to change, that are hardware-facing, or that would be expensive to replace. Do not wrap every trivial utility library.
- Vendor SDKs may use their own threads, global state, or blocking calls. Document these behaviors in the adapter and test them on target hardware. Behavior varies by vendor and version.

### Security of the Supply Chain

Third-party code is a primary attack and failure surface. Notable public incidents illustrate the categories:

| Incident | Year | Category |
| --- | --- | --- |
| **Heartbleed** (OpenSSL) | 2014 | Serious defect in a widely embedded library |
| **left-pad removal** (npm) | 2016 | Maintainer withdrawing a small package broke many builds |
| **Log4Shell** (CVE-2021-44228) | 2021 | Critical vulnerability in ubiquitous logging library, hard to inventory |
| **xz-utils backdoor** (CVE-2024-3094) | 2024 | Malicious code inserted through a compromised maintainer relationship |

#### Threat Categories

- **Known vulnerabilities:** published CVEs in dependencies you ship.
- **Malicious packages:** typosquatting (a name similar to a popular one), dependency confusion (a public package shadowing an internal package name), and account-takeover of legitimate packages.
- **Compromised build or distribution:** tampered artifacts, compromised CI credentials, or unsigned releases.
- **Abandoned or hijackable projects:** unmaintained packages whose names or repositories can be taken over.
- **Vulnerabilities in binaries you cannot inspect:** vendor SDKs and firmware, where you rely on the vendor's disclosure.

#### Controls

| Control | Purpose | Representative Tools and Practices |
| --- | --- | --- |
| **Vulnerability scanning** | Match components against advisory databases | OSV-Scanner, `pip-audit`, `npm audit`, `cargo audit`, Trivy, Grype, Dependabot alerts |
| **Lock files with hashes** | Detect tampering and force reproducibility | `pip install --require-hashes`, lockfiles, image digests |
| **Private registry / mirror** | Prevent dependency confusion, survive upstream removal | Artifact repositories with allow-listed upstreams |
| **Scoped internal namespaces** | Avoid confusion with public names | Reserved prefixes, explicit index configuration |
| **Signature and provenance verification** | Confirm artifacts come from expected builders | Sigstore/cosign, SLSA provenance attestations |
| **Repository health scoring** | Flag risky upstream practices | OpenSSF Scorecard |
| **Least-privilege CI** | Limit damage if a dependency or action is compromised | Pinned action versions, minimal tokens, isolated build runners |
| **Reproducible builds** | Verify that source produces the shipped binary | Deterministic toolchains, pinned base images |
| **VEX statements** | Record whether a known vulnerability is actually exploitable in your product | Vulnerability Exploitability eXchange documents |

**SLSA** (Supply-chain Levels for Software Artifacts) is a framework of graduated requirements for build integrity and provenance. Level definitions and naming have evolved, so consult the current specification.

#### Triage and Response

Not every advisory demands emergency action. Assess:

- **Reachability:** does your code actually call the vulnerable function or expose the vulnerable feature?
- **Exposure:** is the affected interface reachable from a network, an operator, or only an isolated bus?
- **Impact:** what is the effect on safety, availability, confidentiality, or integrity of the robot?
- **Fix availability:** patch, workaround, configuration change, or replacement.

A simple prioritization aid, using severity (for example a CVSS base score $C$ from 0 to 10), exposure $E\in[0,1]$, and reachability $R\in[0,1]$:

$$P = C \times E \times R$$

Higher $P$ means earlier remediation. [Inference] This is a ranking heuristic and not a validated risk model. Robots add a physical-consequence dimension, so any vulnerability that could permit unauthorized motion commands deserves priority regardless of its raw score.

Define **service-level targets** for response by severity (for example, days for critical issues), and decide in advance how patches reach fielded robots, including those at sites with restricted connectivity.

### Keeping Dependencies Current

Falling behind is a debt that compounds: the larger the version gap, the harder and riskier the eventual upgrade. Staleness can be measured with **libyears**:

$$\text{libyears} = \sum_{d\in\text{deps}} \frac{\text{date}(\text{latest}_d) - \text{date}(\text{used}_d)}{365}$$

Track the trend and set a threshold that triggers planned upgrade work.

**Update strategies**

- **Automated update proposals:** Dependabot or Renovate opens small, reviewable pull requests that CI validates. Group low-risk updates, and review major-version bumps individually.
- **Regular cadence:** schedule dependency updates on a recurring basis (for example, each sprint or monthly) instead of waiting for emergencies.
- **Upgrade in small steps:** move one major version at a time, and read release notes and deprecation warnings.
- **Test matrix:** run tests against the current pinned set *and* the latest versions in a non-blocking job, to see breakage early.
- **Respect platform windows:** align updates of the middleware distribution, OS, and compiler with their support schedules, and plan migrations well before end of life.
- **Deprecation tracking:** treat deprecation warnings as backlog items, and fail CI on them for internal APIs.

Robotics-specific caution: an update that is safe in a test environment can change timing, numerical results, or driver behavior on real hardware. Require simulation regression and hardware-in-the-loop evidence for updates to control, perception, and driver dependencies, and document any behavior differences.

### Working with Upstream

Healthy participation reduces long-term maintenance cost.

- **Report issues well:** include versions, a minimal reproduction, expected vs. actual behavior, and logs. Search existing issues first.
- **Read contribution guidelines** (CONTRIBUTING files, code of conduct, DCO or CLA requirements) before submitting.
- **Send small, focused patches** with tests, following the project's style.
- **Understand contributor agreements:** some projects require a Contributor License Agreement or a Developer Certificate of Origin sign-off. Check that your employer permits contribution.
- **Coordinate security reports privately** through the project's disclosure channel, not public issues.
- **Budget for it:** contributing upstream and carrying local patches both cost time. Contributing typically costs less over a multi-year horizon than maintaining a divergent fork.
- **Support critical dependencies:** for components your product depends on heavily, consider sponsorship, paid support, or dedicating engineer time.
- **Attribute correctly:** do not remove copyright headers or license notices when incorporating code.

### Dependency Register

Track every significant third-party component with metadata that supports decisions.

```yaml
- name: vendorA-gripper-sdk
  version: 3.4.2
  source: vendor portal (contract 2024-118)
  type: commercial-binary
  license: proprietary
  redistribution_allowed: false
  purpose: gripper control
  wrapper: src/drivers/vendor_a_gripper.cpp
  safety_relevant: true
  owner: hardware-team
  support_until: 2028-12
  review_date: 2026-Q4
  exit_plan: Gripper interface allows Vendor B adapter; estimated 3 weeks

- name: eigen
  version: 3.4.0
  source: upstream release archive
  type: oss-library
  license: MPL-2.0
  purpose: linear algebra
  wrapper: none (header-only, used directly)
  safety_relevant: true
  owner: motion-team
  review_date: 2026-Q4
  notes: verified numerics on target compiler; pinned via Conan lockfile
```

**Key Points**

- Every entry has an **owner**, a **review date**, and an **exit plan** for critical items.
- Flag `safety_relevant` components so they receive extra review on updates.
- Record approved policy exceptions here with a rationale and an expiry date.

### Worked Example: License and Pinning Policy Check

**Example**

This script inspects installed Python distributions, compares declared licenses against an allow-list and a review-list, and reports components needing attention. It uses only the standard library. License metadata in packages is inconsistent, so unknown results should be resolved manually.

```python
#!/usr/bin/env python3
"""license_check.py - report installed-package licenses against a policy (illustrative)."""
import re
import sys
from importlib.metadata import distributions

ALLOW = {"MIT", "BSD", "APACHE", "ISC", "PSF", "MPL"}        # permitted families
REVIEW = {"LGPL", "GPL", "AGPL", "EPL", "CDDL"}              # require human review
DENY_KEYWORDS = {"SSPL", "BUSL", "COMMONS CLAUSE", "PROPRIETARY"}


def declared_license(dist) -> str:
    meta = dist.metadata
    text = (meta.get("License-Expression") or meta.get("License") or "").strip()
    classifiers = [c for c in (meta.get_all("Classifier") or []) if c.startswith("License ::")]
    # Prefer classifiers when the License field is empty or a very long license text
    if (not text or len(text) > 100) and classifiers:
        text = "; ".join(c.split("::")[-1].strip() for c in classifiers)
    return text or "UNKNOWN"


def classify(license_text: str) -> str:
    upper = license_text.upper()
    if upper == "UNKNOWN":
        return "UNKNOWN"
    if any(k in upper for k in DENY_KEYWORDS):
        return "DENY"
    # Check copyleft before permissive, since "LGPL" contains "GPL" and dual terms can mix families
    tokens = set(re.findall(r"[A-Z]+", upper))
    if tokens & REVIEW or any(r in upper for r in REVIEW):
        return "REVIEW"
    if any(a in upper for a in ALLOW):
        return "ALLOW"
    return "UNKNOWN"


def main() -> int:
    rows, problems = [], 0
    for dist in sorted(distributions(), key=lambda d: (d.metadata["Name"] or "").lower()):
        name = dist.metadata["Name"] or "?"
        lic = declared_license(dist)
        verdict = classify(lic)
        rows.append((name, dist.version, lic[:40], verdict))
        if verdict in {"DENY", "UNKNOWN", "REVIEW"}:
            problems += 1

    print(f"{'package':28} {'version':12} {'license':40} verdict")
    for name, ver, lic, verdict in rows:
        if verdict != "ALLOW":
            print(f"{name:28} {ver:12} {lic:40} {verdict}")
    print(f"\n{len(rows)} packages checked, {problems} need attention")
    return 1 if any(r[3] == "DENY" for r in rows) else 0


if __name__ == "__main__":
    sys.exit(main())
```

**Output**

Illustrative output (hypothetical packages):

```plaintext
package                      version      license                                  verdict
numpy                        1.26.4       BSD-3-Clause AND 0BSD AND MIT AND Zli    REVIEW
some-vision-lib              0.9.1        UNKNOWN                                  UNKNOWN
pyqt-example                 6.5.0        GPL-3.0-only                             REVIEW

152 packages checked, 3 need attention
```

The `numpy` line shows a limitation of keyword matching: composite license expressions (including bundled components) can trip a naive classifier. Dedicated tools such as ScanCode Toolkit, ORT, or `cargo-deny` (for Rust) parse SPDX expressions and resolve them more reliably. Use a script like this as a starting point or a fast smoke test, not as a compliance determination.

### Worked Example: CI Pipeline for Dependency Hygiene

**Example**

```yaml
# .github/workflows/supply-chain.yml (illustrative; action and tool versions vary)
name: supply-chain
on:
  pull_request:
  schedule:
    - cron: "0 5 * * 1"      # weekly scan to catch newly published advisories

jobs:
  dependency-checks:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4

      - name: Install locked dependencies (hash-verified)
        run: |
          python -m pip install --upgrade pip
          pip install --require-hashes -r requirements.lock

      - name: Vulnerability audit (Python)
        run: |
          pip install pip-audit
          pip-audit -r requirements.lock

      - name: Generate SBOM and scan it
        run: |
          # Syft and Grype are installed via their documented install methods
          syft dir:. -o cyclonedx-json=sbom.cdx.json
          grype sbom:sbom.cdx.json --fail-on high

      - name: License policy check
        run: python tools/license_check.py

      - name: Upload SBOM artifact
        uses: actions/upload-artifact@v4
        with:
          name: sbom
          path: sbom.cdx.json
```

Notes: pin third-party actions to full commit hashes for stronger integrity than version tags, keep `permissions` minimal, and treat the scheduled run as important, since a build that passed last month can be vulnerable today. Command names, flags, and installation steps for scanning tools change between versions, so verify against their documentation.

### Vendor and Commercial Component Management

Commercial and binary-only components need extra contractual and technical care.

- **Escrow and continuity:** for critical components, consider source-code escrow or contractual rights to continued support and access to older versions.
- **Support lifecycle:** record end-of-support dates, and plan replacement before they arrive.
- **ABI and platform lock-in:** binary SDKs tie you to specific compilers, C++ standard library versions, and OS releases. Isolate them in a separate process or shared library boundary where practical.
- **Process isolation:** running a vendor component in its own process limits the blast radius of crashes, memory corruption, or blocking behavior, at the cost of interprocess communication overhead.
- **Verification at the boundary:** treat vendor output as untrusted for validity purposes: check ranges, non-finite values, and timestamps even if the SDK is well regarded.
- **Security disclosures:** ask vendors for their vulnerability disclosure policy and SBOM, and how patches are delivered.
- **Safety evidence:** if a component participates in a safety function, request the vendor's certification or assessment evidence. Do not assume that a component is suitable for safety use because it is popular. Applicable standards and required evidence vary by industry.
- **Contractual terms:** review redistribution rights, audit clauses, liability limits, and termination behavior with legal counsel.

### Third-Party Code in Safety-Related Systems

Software that was not developed under your safety lifecycle can still be used, but it requires justification.

- **Prior-use or proven-in-use arguments:** functional-safety standards allow such arguments in some circumstances, but they demand documented operating history and change control. [Unverified] Acceptability depends on the specific standard, integrity level, and assessor.
- **Qualification effort:** extra verification (testing, static analysis, code review of critical paths) may be needed for open-source components used in safety functions.
- **Freeze and control:** pin versions tightly, and route updates through formal change control with regression evidence.
- **Segregation:** keep non-qualified third-party code outside the safety function where possible, and use independent monitoring to bound its behavior.
- **Document the rationale:** record why each third-party component is acceptable in its role.

Refer to your organization's safety engineers and the applicable standards for the required process.

### Dependency Lifecycle

```mermaid
flowchart TD
    A[Identify need] --> B[Evaluate candidates]
    B --> C{Pass license, security, and health gates?}
    C -->|No| D[Reject or find alternative]
    C -->|Yes| E[Integrate behind an interface]
    E --> F[Pin version and record in register]
    F --> G[Generate SBOM in CI]
    G --> H[Monitor advisories and releases]
    H --> I{Update or vulnerability?}
    I -->|Update available| J[Automated PR and CI validation]
    I -->|Vulnerability| K[Triage by reachability and exposure]
    J --> L[Regression on simulation and hardware]
    K --> L
    L --> M[Deploy to fleet]
    M --> H
    H --> N{Abandoned or unsuitable?}
    N -->|Yes| O[Execute exit plan: replace or fork]
    O --> B
```

### Common Pitfalls and Anti-Patterns

- **Unpinned builds:** floating versions make builds non-reproducible, and a passing build today can fail or behave differently tomorrow.
- **Depending on "latest" tags:** container images and packages referenced by moving tags change silently. Use digests and lock files.
- **Ignoring transitive dependencies:** most of your dependency graph is not what you explicitly declared.
- **License review only at release time:** discovering a conflict late forces rewrites. Scan on every dependency change.
- **Copy-pasting code without provenance:** untracked snippets carry unknown licenses and never receive security fixes.
- **Spreading a vendor API through the codebase:** replacement becomes a rewrite. Wrap it.
- **Over-wrapping:** adapters for trivial utilities add indirection without benefit.
- **Never updating:** a large version gap makes eventual upgrades risky and urgent security patches painful.
- **Blindly auto-merging updates:** automated updates still need test evidence, especially for hardware-facing code.
- **Trusting popularity as security:** widely used packages can still be compromised or have unmaintained sections.
- **Silent local patches:** undocumented modifications to vendored or forked code get lost or overwritten during updates.
- **Assuming binaries are safe or portable:** closed binaries may hide vulnerabilities and constrain platform choices.
- **No exit plan:** a critical dependency with no alternative and no abstraction is a hostage situation.
- **Fabricated or unverified compliance claims:** state only what you have verified, and involve counsel for licensing conclusions.
- **Dependency confusion exposure:** internal package names that also exist on public indexes can be hijacked. Configure index priority and reserve names.

### Adoption Checklist

- [ ] An approved license allow-list, review-list, and deny-list exists and is enforced in CI
- [ ] Every dependency addition passes documented license, security, and health gates
- [ ] Application and image builds use pinned, hash-verified lock files
- [ ] Container base images are referenced by digest
- [ ] Source dependencies (for example ROS `.repos` entries) are pinned to commit hashes
- [ ] An SBOM is generated from each release build and stored with the artifact
- [ ] Vulnerability scanning runs on pull requests and on a recurring schedule
- [ ] A triage process and response targets exist for new advisories, including fielded-robot patching
- [ ] Significant dependencies are wrapped behind project-owned interfaces
- [ ] A dependency register records owner, review date, and exit plan for critical items
- [ ] Forks and local patches are documented, minimal, and tracked against upstream
- [ ] Middleware distribution, OS, and compiler end-of-life dates are tracked
- [ ] Notices and license texts are assembled and shipped with the product
- [ ] Safety-relevant third-party components have documented justification and change control
- [ ] Dependency updates for control, perception, and driver code require simulation and hardware regression evidence

**Conclusion**

Third-party and open-source code is the majority of most robotics software, so managing it is a core engineering discipline rather than an administrative chore. Effective practice evaluates dependencies against explicit gates (fit, license, security, health, exit cost), pins and hashes versions for reproducible builds, isolates significant dependencies behind interfaces the project controls, and keeps an SBOM and a dependency register that make impact analysis fast. It also maintains a steady update cadence, contributes upstream where practical, and applies stronger controls to vendor binaries and to components near safety functions. Licensing conclusions and safety qualification decisions should involve legal and safety specialists, and tooling supports these decisions but does not replace them.

**Related Topics**

- Software bill of materials generation and VEX workflows
- Open-source license compliance programs and notice generation
- Software supply-chain security frameworks (SLSA, Sigstore, OpenSSF Scorecard)
- Reproducible builds and hermetic build environments
- Package management for C++ (Conan, vcpkg) and Python (uv, pip-tools, Poetry)
- ROS 2 workspace management, overlays, and distribution migration
- Adapter, facade, and anti-corruption layer design patterns
- Technical debt tracking for outdated dependencies
- Vulnerability management and patch deployment for fielded robots
- Qualification of pre-existing software under functional-safety standards
- Contributing to open-source projects and maintaining forks