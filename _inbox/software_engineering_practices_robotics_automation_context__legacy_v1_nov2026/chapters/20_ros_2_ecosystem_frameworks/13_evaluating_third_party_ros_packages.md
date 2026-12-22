## Evaluating Third Party ROS Packages


### Overview

A robotics software stack is mostly code the team did not write. Drivers, perception libraries, planners, message definitions, visualization plugins, and simulation assets usually come from other organizations. ROS 2 development is federated: its open source code is spread across many repositories with different authors, maintainers, and contributors. Adding a package to that stack means taking on its bugs, its release schedule, its licensing terms, its security posture, and its abandonment risk. [github](https://github.com/ros-infrastructure/rep/blob/master/rep-2005.rst)

**Evaluating a third-party package** is a structured process for deciding whether, and how, to depend on code you do not control. The goal is not to find a perfect package. It is to make the risks visible, cap them with technical measures (pinning, wrapping, sandboxing, testing), and record the decision so that it can be revisited.

This reference covers:

- the places third-party code comes from and how much each can be trusted,
- an evaluation process with explicit gates and a weighted scorecard,
- the criteria themselves: fit, distribution compatibility, maintenance health, quality, interface design, dependencies, licensing, security, performance, and exit cost,
- practical tools and scripts for gathering evidence,
- how to integrate a chosen package safely and keep monitoring it.

**Key Points**

- Separate **gates** (must pass, such as license compatibility, distribution support, and absence of known critical flaws) from **scored criteria** (maintenance, quality, design). A high score should never compensate for a failed gate.
- REP-2004 defines package quality categories intended to help both maintainers and consumers judge quality, covering versioning, change control, documentation, testing, dependencies, platform support, and security. A quality declaration is evidence, not proof. Verify the claims. [ros](https://docs.ros.org/en/independent/api/rep/html/rep-2004.html)
- The ROS 2 release cadence determines how long a package's target distribution remains supported. Check the distribution's end-of-life date, not just the package's last commit.
- Evidence beats reputation. Read the repository, run the tests, build in a clean environment, and replay your own data through the package before adopting it.
- Pin exact source revisions, isolate the package behind your own interfaces, and keep a documented exit plan.
- Evaluation does not end at adoption. Dependencies need periodic re-evaluation, vulnerability monitoring, and upgrade planning.

---

### Where Third-Party Packages Come From

How a package reaches your system determines what you can verify about it.

| Channel | Examples | What you get | Typical trust level |
| --- | --- | --- | --- |
| **Distribution binaries** | `apt install ros-<distro>-<pkg>` | Packages released into the ROS distribution and built by the ROS build farm | Higher: built from a recorded release, with a known maintainer |
| **Released but not yet synced** | Testing repositories | Newer binaries before they reach the main repository | Medium: useful for early testing |
| **Source-only repositories** | GitHub or GitLab project cloned into a workspace | Whatever is on the chosen branch | Variable: no release process may exist |
| **Vendor SDKs and apt repositories** | Hardware vendors, GPU vendors, cloud vendors | Vendor-built packages, sometimes with closed-source libraries | Depends on the vendor's support commitments |
| **Language-ecosystem packages** | Python (`pip`), system libraries (`apt`), conda | Non-ROS dependencies pulled by rosdep keys or manual install | Variable: large transitive trees |
| **Container images** | Prebuilt images bundling packages | Opaque combination of layers | Low unless built from reviewed sources and pinned |
| **Models, datasets, maps, assets** | Neural-network weights, URDF/mesh packs | Data with its own licenses and provenance | Variable and often overlooked |

Two terms recur throughout. **rosdistro** is the index repository that lists which source repositories and versions are released into each ROS distribution. **rosdep** is the tool that resolves dependency keys (such as a system library name) to the right package-manager package on each platform. Released packages are built by the build farm from release repositories created with the **bloom** tool, so a package that appears in the distribution has at least been built there. ROS package index pages show fields such as license, build type, the repository and branch used, the last-updated date, development status, and release status. Those fields are a quick first screen. [ros](https://index.ros.org/p/rmf_fleet_adapter/)

---

### Evaluation Process

The process below moves from cheap checks to expensive ones so that unsuitable candidates are dropped early.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Third-Party Package Evaluation Pipeline (svg_diagram)</title>
<rect width="820" height="360" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Evaluation Pipeline (svg_diagram)</text>
<rect x="15" y="60" width="115" height="100" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="72" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">1 Discover</text>
<text x="72" y="105" text-anchor="middle" fill="#0f172a">Define needs</text>
<text x="72" y="122" text-anchor="middle" fill="#0f172a">Shortlist 2 to 4</text>
<text x="72" y="139" text-anchor="middle" fill="#0f172a">candidates</text>
<rect x="148" y="60" width="115" height="100" rx="6" fill="#fef9c3" stroke="#ca8a04" />
<text x="205" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">2 Gate checks</text>
<text x="205" y="105" text-anchor="middle" fill="#0f172a">License, distro,</text>
<text x="205" y="122" text-anchor="middle" fill="#0f172a">end of life, known</text>
<text x="205" y="139" text-anchor="middle" fill="#0f172a">critical issues</text>
<rect x="281" y="60" width="115" height="100" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="338" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">3 Deep review</text>
<text x="338" y="105" text-anchor="middle" fill="#0f172a">Maintenance, tests,</text>
<text x="338" y="122" text-anchor="middle" fill="#0f172a">security, deps,</text>
<text x="338" y="139" text-anchor="middle" fill="#0f172a">interface design</text>
<rect x="414" y="60" width="115" height="100" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="471" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">4 Trial</text>
<text x="471" y="105" text-anchor="middle" fill="#0f172a">Sandboxed spike,</text>
<text x="471" y="122" text-anchor="middle" fill="#0f172a">bag replay,</text>
<text x="471" y="139" text-anchor="middle" fill="#0f172a">performance</text>
<rect x="547" y="60" width="115" height="100" rx="6" fill="#fee2e2" stroke="#dc2626" />
<text x="604" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">5 Decide</text>
<text x="604" y="105" text-anchor="middle" fill="#0f172a">Scorecard and</text>
<text x="604" y="122" text-anchor="middle" fill="#0f172a">decision record;</text>
<text x="604" y="139" text-anchor="middle" fill="#0f172a">pin, wrap, or fork</text>
<rect x="680" y="60" width="115" height="100" rx="6" fill="#f1f5f9" stroke="#64748b" />
<text x="737" y="82" text-anchor="middle" font-weight="bold" fill="#0f172a">6 Monitor</text>
<text x="737" y="105" text-anchor="middle" fill="#0f172a">Advisories,</text>
<text x="737" y="122" text-anchor="middle" fill="#0f172a">upgrades, yearly</text>
<text x="737" y="139" text-anchor="middle" fill="#0f172a">re-evaluation</text>
<line x1="130" y1="110" x2="148" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#ep)" />
<line x1="263" y1="110" x2="281" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#ep)" />
<line x1="396" y1="110" x2="414" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#ep)" />
<line x1="529" y1="110" x2="547" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#ep)" />
<line x1="662" y1="110" x2="680" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#ep)" />
<line x1="205" y1="160" x2="205" y2="230" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#ep)" />
<line x1="338" y1="160" x2="338" y2="230" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#ep)" />
<line x1="471" y1="160" x2="471" y2="230" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#ep)" />
<rect x="190" y="230" width="296" height="36" rx="6" fill="#ffffff" stroke="#dc2626" />
<text x="338" y="253" text-anchor="middle" fill="#0f172a">Reject, or move to the next candidate</text>

<text x="410" y="312" text-anchor="middle" font-weight="bold" fill="`#0f172a`">Outputs: decision record, pinned source, SBOM, test suite, exit plan</text>

<text x="410" y="332" text-anchor="middle" fill="`#475569`">Cheap checks come first so that expensive trials are spent only on viable candidates.</text>

</svg>

```mermaid
flowchart TD
    A[Need identified: capability, constraints, timeline] --> B[Shortlist candidates and the build-it-yourself option]
    B --> C{Gate: license acceptable?}
    C -->|No| X[Reject]
    C -->|Yes| D{Gate: supports target ROS distribution and platform?}
    D -->|No| X
    D -->|Yes| E{Gate: distribution not near end of life?}
    E -->|No| X
    E -->|Yes| F{Gate: no known unmitigated critical vulnerability?}
    F -->|No| X
    F -->|Yes| G[Deep review: scored criteria]
    G --> H[Sandboxed trial with your own data]
    H --> I{Meets requirements and thresholds?}
    I -->|No| X
    I -->|Yes| J{Adoption mode}
    J --> K[Adopt as is, pinned]
    J --> L[Adopt behind a wrapper]
    J --> M[Fork and maintain]
    K --> N[Record decision, generate SBOM, schedule re-evaluation]
    L --> N
    M --> N
```

---

### Step 1: Define the Need Before Looking at Candidates

An evaluation is only as good as its requirements. Write down:

- **Functional needs.** Inputs, outputs, supported hardware models, algorithms, accuracy targets.
- **Non-functional needs.** Latency and rate, CPU/GPU/memory budgets, determinism, startup time, behavior under packet loss, supported architectures (for example `amd64` and `arm64`).
- **Environment.** Target ROS distribution, operating system, middleware, container policy, offline operation, real-time requirements, safety requirements.
- **Organizational constraints.** License policy, procurement rules, export or data-handling restrictions, support expectations.
- **The alternative.** Include "write it ourselves" and "use the standard ROS package for this" as candidates. The best third-party package is sometimes one already in the distribution.

---

### Step 2: Gates

Gates are pass/fail. A candidate that fails a gate is rejected or must be remediated before scoring.

#### Gate: License

The license must be compatible with how you distribute your product. The `<license>` tag in `package.xml` is a first indication, but it can be wrong or incomplete, so check the repository's license file and the licenses of dependencies and bundled assets.

| License family | Typical examples | Practical impact for a commercial robot product |
| --- | --- | --- |
| Permissive | Apache-2.0, BSD-2/3-Clause, MIT | Few obligations (attribution, notices); Apache-2.0 adds an explicit patent grant |
| Weak copyleft | LGPL-2.1/3.0, MPL-2.0, EPL-2.0 | Obligations on modifications to the library; linking and distribution rules need review |
| Strong copyleft | GPL-2.0/3.0, AGPL-3.0 | Can require releasing combined work under the same license; AGPL extends to network use |
| Source-available or custom | Business-source, non-commercial, research-only | May prohibit your use case |
| Proprietary / vendor EULA | Vendor SDKs, closed-source drivers | Check redistribution, field-of-use, audit, and termination terms |
| None stated | Repositories without a license | Default copyright applies: you have no right to use or modify the code |

This is general information, not legal advice. For anything ambiguous, involve legal counsel.

Also check **non-code assets**: neural-network weights, datasets, meshes, maps, and fonts often have different licenses from the code that loads them. A permissively licensed inference node paired with a non-commercial model is a non-commercial dependency.

#### Gate: Distribution and Platform Support

A package must build and run on the ROS distribution, operating system, and CPU architecture you deploy.

ROS 2 publishes a new distribution every year on May 23rd. Releases in even-numbered years are long-term-support releases supported for five years, and odd-year releases are supported for about a year and a half. The Lyrical Luth release timeline lists May 2031 as the end of life, after which updates, including security updates, stop. The Rolling distribution is a staging area for future stable releases, and most users are advised to use the most recent stable release instead. [ros 2 +2](https://endoflife.date/ros-2)

Questions to answer:

- Is there a branch, tag, or release for **your** distribution, or only for another one? A package that supports only a newer or older distribution may need porting.
- When does your target distribution reach end of life, and does the package have a plan for the next one?
- Does it support your CPU architecture and operating system? Prebuilt binaries for `amd64` do not imply `arm64`.
- Does it work with your middleware (for example Fast DDS, Cyclone DDS, or Zenoh)? Packages that depend on middleware-specific behavior can break when the middleware changes.
- For packages with **custom message or service definitions**: ROS 2 messages carry a type hash derived from their definition in recent distributions. Renaming or reordering fields changes the interface, so mixing versions of an interface package across machines or distributions can silently break communication.

#### Gate: Known Defects and Vulnerabilities

Search the issue tracker and any advisory feed for open critical bugs, data-corruption reports, and security issues. Do this before investing in a trial. Interpret vulnerability databases carefully: ROS and its packages have had batches of vulnerability identifiers that were publicly disputed. A 2024 security-mailing-list thread discusses 83 CVEs assigned to ROS that core developers and others challenged as likely not real vulnerabilities. Treat a database entry as a prompt to investigate, not as proof either way. Read the underlying report, check affected versions, and determine whether the issue is reachable in your use. [openwall](https://www.openwall.com/lists/oss-security/2024/04/23/5)

#### Gate: Other Mandatory Properties

Depending on your organization, add gates for: no network access at build time, no telemetry, availability of source (not binary-only), ability to build offline from a mirror, and absence of required privileged execution.

---

### Step 3: Scored Criteria

#### 3.1 Fit and Functionality

- Does it solve the problem with the accuracy, rate, and hardware coverage required?
- How much of the package would you actually use? A large framework adopted for one feature carries the cost of all of it.
- Does it implement a **standard** interface (for example standard sensor messages, `ros2_control` hardware interfaces, or Nav2 plugin interfaces) so that it can be replaced later?

#### 3.2 Maintenance Health

Maintenance is the best predictor of whether the package will still work after your next distribution upgrade. Collect evidence rather than impressions:

| Signal | What to look at | Concern |
| --- | --- | --- |
| Recency | Date of last commit and last release | Long silence, especially after a new distribution is released |
| Release process | Tagged releases, changelogs, presence in the distribution index | Only a moving `main` branch; no tags |
| Responsiveness | Time to first response on issues and pull requests; ratio of open to closed | Unanswered issues for months |
| Contributor base | Number of active contributors; share of commits by the top contributor | A single maintainer ("bus factor" of 1) |
| Distribution branches | Branches or releases per ROS distribution | Only one distribution supported |
| Organizational backing | Company or foundation sponsorship; commercial support options | Hobby project powering a product |
| Governance | Maintainer list in `package.xml`, contributing guide, code of conduct, review policy | No visible review |
| Archived or deprecated | Archive flag; README notice; "use X instead" | Archived repositories |

Two quantities are useful and easy to compute.

**Recency score.** Recent activity matters more than old activity. With a half-life $t_{1/2}$ (for example 180 days) and $\Delta t$ days since the last meaningful commit:

$$h = 2^{-\Delta t / t_{1/2}}$$

With $t_{1/2} = 180$ days, a package last updated 90 days ago scores $h = 2^{-0.5} \approx 0.71$, and one last updated 365 days ago scores $h = 2^{-2.03} \approx 0.24$. Use this as a rough indicator, not a verdict. Stable, finished libraries can legitimately change rarely.

**Bus factor.** The smallest number of contributors whose commits account for at least half of all commits in the last year. A value of 1 means one person holds the project.

#### 3.3 Quality Evidence

REP-2004 defines five quality levels, with Level 1 as the highest and Level 5 as the default, and says inclusion in a level depends on policies for versioning, change control, documentation, testing, dependencies, platform support, and security. A package claiming a level should include a quality declaration that states the level and justifies each requirement. Treat that document as a structured set of claims to verify. [openrobotics](https://reps.openrobotics.org/rep-2004/)[ros](https://docs.ros.org/en/independent/api/rep/html/rep-2004.html)

Read quality declarations critically:

- One published declaration claims Level 4 for a package and openly notes that it has not been externally peer-reviewed and is not on any Level 4 registry. That candor is useful, and it shows that a declaration is self-reported. [ros](https://docs.ros.org/en/iron/p/rmf_traffic_ros2/standard_docs/QUALITY_DECLARATION.html)
- Another declaration claims Level 4 only when used with a Level 4 middleware and notes that some of its ROS dependencies have no quality declaration at all. The quality of a package is bounded by what it depends on. [ros](https://docs.ros.org/en/jazzy/p/ros2acceleration/__QUALITY_DECLARATION.html)
- At the highest level, a package may not have direct runtime ROS dependencies below its own level, and non-ROS dependencies need a justification of equivalent quality. Use the same principle in your own review: a polished package on top of an unmaintained library is only as reliable as the library. [openrobotics](https://reps.openrobotics.org/rep-2004/)
- The curated list of ROS 2 common packages requires Level 3 or better and a documented response process for vulnerability reports. Common-package status is therefore a strong positive signal, but most third-party packages are outside that list. [github](https://github.com/ros-infrastructure/rep/blob/master/rep-2005.rst)

Verify the claims directly:

- Are there automated tests (unit, integration, launch tests)? Do they run in CI on every change, on your target distribution?
- Do linters and static analysis run in CI (the standard ROS 2 `ament` linters, `clang-tidy`, `cppcheck`)?
- What is the test coverage, and do tests exercise failure paths rather than only the happy path?
- Is the public API documented, with a stability or deprecation policy and semantic versioning?
- Are releases reproducible from tags?

#### 3.4 Interface and Design Quality

A package can be well maintained and still awkward to integrate. Inspect its ROS interface:

- **Standard message types** where they exist, and clearly documented custom types where they do not.
- **QoS profiles** appropriate to the data (sensor data best-effort, state or configuration reliable and transient-local) and configurable through parameters.
- **Parameters** that are declared with types, ranges, and descriptions, with sensible defaults, and reconfigurable at runtime where appropriate.
- **Naming**: relative topic and service names that can be remapped and namespaced. Hard-coded absolute names make multi-robot use painful.
- **Frames**: configurable frame IDs, consistent with the ROS coordinate-frame conventions. Hard-coded frame names such as `base_link` limit reuse.
- **Lifecycle**: use of managed (lifecycle) nodes where start-up ordering and recovery matter.
- **Composition**: components that can be loaded into a shared container for efficient intra-process communication.
- **Time handling**: support for simulated time and use of message timestamps rather than wall time where required.
- **Shutdown and error behavior**: clean shutdown, no crashes on malformed or missing input, clear diagnostics.
- **Extensibility**: plugin interfaces, documented extension points, and separation of core library from ROS wrapper code. A core library with a thin ROS wrapper is easier to reuse and test.

#### 3.5 Dependency Analysis

Every dependency is another package you adopt. Build the full dependency picture:

```bash
# Direct and transitive ROS dependencies from the workspace
colcon list --topological-order
colcon graph --dot | dot -Tsvg > deps.svg

# What rosdep would install (simulated, nothing installed)
rosdep install --from-paths src --ignore-src --rosdistro lyrical -y --simulate

# The dependency keys the packages declare
rosdep keys --from-paths src --ignore-src --rosdistro lyrical

# For a released binary package
apt-cache depends ros-lyrical-<pkg>
apt-cache policy ros-lyrical-<pkg>
```

Look for:

- Dependencies that are unmaintained, unpinned, or from unusual sources.
- Large native libraries (GPU toolkits, computer-vision stacks) with version constraints that conflict with the rest of your system.
- Python dependencies installed with `pip` into the system environment, which can conflict with the operating system's package manager. Prefer isolated environments or packaged dependencies.
- Packages that pull source or binaries at build time (see the security section).
- Circular or excessive coupling to unrelated frameworks.

#### 3.6 Performance and Resource Behavior

Measure on your hardware with your data:

- **Throughput and latency** from input to output under nominal and peak load.
- **CPU, GPU, and memory** use over time, including startup spikes and slow leaks.
- **Allocations and locking** in callbacks, if the package participates in a real-time or low-jitter loop.
- **Behavior under stress**: dropped messages, bursty input, slow consumers, high publisher counts.
- **Message copies and serialization** cost, and whether the package supports efficient transports.

```bash
ros2 topic hz /candidate/output
ros2 topic bw /candidate/output
ros2 topic delay /candidate/output          # requires header timestamps
pidstat -p "$(pgrep -f candidate_node)" 1   # CPU per process
/usr/bin/time -v ros2 run candidate_pkg candidate_node
```

For deeper analysis, use tracing (`ros2_tracing`), `valgrind --tool=massif` or `heaptrack` for memory, and compare against a baseline such as the previous solution.

#### 3.7 Documentation and Community

- A quickstart that actually works on a clean machine.
- API and parameter documentation, architecture notes, and examples.
- A visible community: discussion forum posts, issue activity, other adopters, and answers to questions that are not from the maintainers.
- Commercial support: terms, response times, and escalation paths, if the project is critical.

#### 3.8 Exit Cost

Estimate how hard it would be to remove the package later. A package behind a narrow interface that you control is cheap to replace. A framework whose types and plugin system permeate your code is expensive. Consider this before adoption, because the cost of leaving rises with the amount of code that depends on it.

---

### Security and Supply Chain Review

Third-party code runs with your robot's privileges, often as root or with hardware access. Review it accordingly.

**Disclosure and response.** REP-2006 sets out how to report vulnerabilities in the ROS 2 common packages and what reporters can expect, and it notes that the ROS Security Working Group may help with related reports outside that scope. That policy covers common packages. Your third-party packages may have their own policy, such as a `SECURITY.md` file, a private reporting channel, or none. Absence of any security contact is a finding. For common packages, the maintainers listed in `package.xml` are contacted privately about vulnerability reports, so check that the maintainer information in a candidate package is current. [github](https://github.com/ros-infrastructure/rep/blob/master/rep-2006.rst)[github](https://github.com/ros-infrastructure/rep/blob/master/rep-2005.rst)

**Provenance and integrity.**

- Does the source come from the official repository, or from a fork or mirror with unclear ownership? Watch for look-alike package names.
- Are releases tagged, and ideally signed? Are binary artifacts built in public CI from tagged sources?
- Does the repository enforce code review and branch protection? Tools such as the OpenSSF Scorecard summarize signals such as code review, pinned dependencies, security policy, signed releases, and dangerous workflow patterns. Treat scores as indicative.

**Build-time behavior.** Search for code that downloads or executes things during the build:

```bash
PKG=src/third_party_pkg

# Network access or arbitrary commands at build time
grep -RInE 'file\(DOWNLOAD|FetchContent_Declare|ExternalProject_Add|execute_process' \
     --include=CMakeLists.txt --include=*.cmake "$PKG"
grep -RInE 'curl |wget |pip install|git clone|npm install' \
     --include=CMakeLists.txt --include=*.cmake --include=setup.py --include=*.sh "$PKG"

# Bundled binaries
find "$PKG" -type f \( -name '*.so' -o -name '*.a' -o -name '*.bin' -o -name '*.dll' -o -name '*.exe' \)
```

Unpinned downloads make a build non-reproducible and open it to tampering. Bundled binaries cannot be reviewed in source form, so they deserve explicit justification and, if possible, a build from source.

**Runtime behavior.**

- Which network ports does it open, and to which hosts does it connect? Does it phone home?
- Which files and devices does it access? Does it need elevated privileges?
- Does it execute external commands or load plugins from paths that an attacker could influence?
- Does it parse untrusted input (files, network data, bags) with memory-unsafe code, and has it been fuzzed?

**Vulnerability and license scanning.**

```bash
syft dir:src/third_party_pkg -o spdx-json > sbom.spdx.json     # software bill of materials
osv-scanner --recursive src/third_party_pkg                    # known vulnerabilities
trivy fs --scanners vuln,secret,license src/third_party_pkg    # vulnerabilities, secrets, licenses
pip-audit -r requirements.txt                                  # Python dependencies
scorecard --repo=github.com/<owner>/<repo>                     # OpenSSF Scorecard
```

A **software bill of materials (SBOM)** is a machine-readable inventory of the components in a build. Generating one for each release lets you answer "are we affected?" quickly when a vulnerability is announced. Scanner output has false positives and false negatives. Triage findings by reachability and exploitability.

---

### Collecting Evidence with Scripts

#### Repository Health Metrics

The script below pulls basic health indicators from the GitHub API and computes the recency score and bus factor. It reads only the first page of commits (up to 100), which is a deliberate simplification. Use an access token to avoid rate limits.

```python
#!/usr/bin/env python3
"""Rough repository health snapshot. Usage: health.py owner repo"""
import datetime as dt
import os
import sys
from collections import Counter

import requests

API = "https://api.github.com"
HEADERS = {"Accept": "application/vnd.github+json"}
if os.getenv("GITHUB_TOKEN"):
    HEADERS["Authorization"] = f"Bearer {os.environ['GITHUB_TOKEN']}"


def get(path, **params):
    r = requests.get(f"{API}{path}", headers=HEADERS, params=params, timeout=30)
    r.raise_for_status()
    return r.json()


def bus_factor(counts):
    total = sum(counts.values())
    running = 0
    for n, (_, c) in enumerate(counts.most_common(), start=1):
        running += c
        if running * 2 >= total:
            return n
    return 0


def main(owner, repo, half_life_days=180):
    meta = get(f"/repos/{owner}/{repo}")
    now = dt.datetime.now(dt.timezone.utc)
    pushed = dt.datetime.fromisoformat(meta["pushed_at"].replace("Z", "+00:00"))
    days = (now - pushed).days
    recency = 2 ** (-days / half_life_days)

    since = (now - dt.timedelta(days=365)).isoformat()
    commits = get(f"/repos/{owner}/{repo}/commits", since=since, per_page=100)
    authors = Counter(
        (c["author"]["login"] if c.get("author") else c["commit"]["author"]["name"])
        for c in commits
    )
    releases = get(f"/repos/{owner}/{repo}/releases", per_page=3)

    print(f"repo:               {owner}/{repo}")
    print(f"archived:           {meta['archived']}")
    print(f"license (SPDX):     {(meta.get('license') or {}).get('spdx_id')}")
    print(f"days since push:    {days}  (recency score {recency:.2f})")
    print(f"commits (<=100/yr): {len(commits)}  authors: {len(authors)}  bus factor: {bus_factor(authors)}")
    print(f"open issues + PRs:  {meta['open_issues_count']}")
    print(f"latest releases:    {[r['tag_name'] for r in releases] or 'none'}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

#### License Inventory

This script lists the `<license>` tags in every `package.xml` under a workspace and classifies them against a policy. Tags can be wrong, so use it to find problems, not to prove compliance.

```python
#!/usr/bin/env python3
"""Inventory package.xml licenses. Usage: licenses.py <workspace/src>"""
import pathlib
import sys
import xml.etree.ElementTree as ET

ALLOW = {"Apache-2.0", "BSD-3-Clause", "BSD-2-Clause", "MIT", "ISC", "BSD"}
REVIEW = {"LGPL-2.1", "LGPL-3.0", "MPL-2.0", "EPL-2.0", "LGPL"}
DENY = {"GPL-2.0", "GPL-3.0", "AGPL-3.0", "GPL", "AGPL"}


def classify(tags):
    if not tags:
        return "UNKNOWN"
    if any(t in DENY for t in tags):
        return "DENY"
    if any(t in REVIEW for t in tags):
        return "REVIEW"
    if all(t in ALLOW for t in tags):
        return "ALLOW"
    return "UNKNOWN"


for path in sorted(pathlib.Path(sys.argv[1]).rglob("package.xml")):
    try:
        root = ET.parse(path).getroot()
    except ET.ParseError as exc:
        print(f"PARSE-ERROR  {path}: {exc}")
        continue
    name = root.findtext("name", default="?")
    tags = [e.text.strip() for e in root.findall("license") if e.text]
    print(f"{classify(tags):8} {name:40} {', '.join(tags) or '(none)'}")
```

---

### Trial Integration

Reading is not enough. Run the package.

**Build in a clean environment.** Use a fresh container or machine with only the declared dependencies, so that undeclared dependencies show up as failures:

```bash
colcon build --packages-up-to candidate_pkg --event-handlers console_direct+
colcon test --packages-select candidate_pkg --event-handlers console_direct+
colcon test-result --verbose
```

Optionally rebuild with sanitizers to expose memory errors in the package's own tests:

```bash
colcon build --packages-select candidate_pkg \
  --cmake-args -DCMAKE_BUILD_TYPE=Debug \
               -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"
colcon test --packages-select candidate_pkg
```

**Run it in a sandbox.** Restrict privileges and network access for the first runs. Nodes within one container still communicate over loopback, so many packages work with the network disabled:

```bash
docker run --rm -it \
  --network none --cap-drop ALL --security-opt no-new-privileges \
  --read-only --tmpfs /tmp \
  -v "$PWD/install:/opt/candidate:ro" \
  ros:lyrical bash
```

(Use your own pinned base image in place of the tag shown.) A package that fails in the sandbox because it needs the network or write access to unexpected paths has told you something about its behavior.

**Inspect its runtime interface.**

```bash
ros2 pkg executables candidate_pkg
ros2 pkg xml candidate_pkg                     # shows package.xml
ros2 run candidate_pkg candidate_node --ros-args --log-level debug
ros2 node info /candidate_node                 # topics, services, actions, parameters
ros2 param list /candidate_node
ros2 topic info -v /candidate/output           # QoS and endpoint details
ros2 doctor
```

**Test with your data.** Replay recorded bags of real sensor data through the package and compare outputs with a reference or with the incumbent solution. Include difficult cases: sensor dropouts, timestamp jumps, empty messages, extreme values, and startup with missing inputs.

**Fault injection.** Kill and restart the node, delay or drop its inputs, change QoS on the other side, and send malformed messages. Observe whether it recovers, crashes, hangs, or produces unsafe output.

**Check lifecycle and shutdown.** Does it exit cleanly on SIGINT? Does it leave hardware in a safe state? Are there leaks across restarts?

**Time-box the trial.** A spike answers specific questions within a few days. If a package needs weeks of effort before it works, that is itself evidence.

---

### Scorecard and Decision

#### Weighted Scoring

Score each criterion from 0 to 5 using written rubrics, and combine with weights $w_i$ that sum to 1:

$$S = \sum_{i} w_i \, s_i$$

Weights should reflect the project. A safety-adjacent component might weight quality and security heavily. A prototype might weight fit and speed.

| Criterion | Weight | Candidate A | Candidate B |
| --- | --- | --- | --- |
| Fit and functionality | 0.20 | 4 | 3 |
| Distribution and platform compatibility | 0.15 | 5 | 4 |
| Maintenance health | 0.15 | 3 | 5 |
| Quality and tests | 0.15 | 2 | 4 |
| Security and supply chain | 0.10 | 2 | 4 |
| Interface and design | 0.10 | 4 | 3 |
| Performance | 0.10 | 4 | 3 |
| Documentation and community | 0.05 | 3 | 4 |

For candidate A: $S_A = 0.20(4) + 0.15(5) + 0.15(3) + 0.15(2) + 0.10(2) + 0.10(4) + 0.10(4) + 0.05(3) = 3.45$, or 69% of the maximum. For candidate B: $S_B = 3.75$, or 75%. The totals are illustrative.

A weighted sum has a weakness: a strong score in one area can hide a fatal weakness in another. Add **per-criterion minimums**. For example, any security score of 1 or lower, or any quality score of 1 or lower for a safety-relevant component, triggers a review regardless of the total. In the example above, candidate A's weak quality and security scores would be flagged even though it leads on fit.

The scorecard can be automated so that it is applied consistently:

```yaml
# scorecard.yaml
weights: {fit: 0.20, compat: 0.15, maintenance: 0.15, quality: 0.15,
          security: 0.10, interface: 0.10, performance: 0.10, docs: 0.05}
minimums: {quality: 2, security: 2}
gates: [license_ok, distro_supported, not_eol, no_critical_vuln]
candidates:
  acme_lidar_driver:
    gates: {license_ok: true, distro_supported: true, not_eol: true, no_critical_vuln: true}
    scores: {fit: 4, compat: 5, maintenance: 3, quality: 2, security: 2,
             interface: 4, performance: 4, docs: 3}
  open_lidar_driver:
    gates: {license_ok: true, distro_supported: true, not_eol: true, no_critical_vuln: true}
    scores: {fit: 3, compat: 4, maintenance: 5, quality: 4, security: 4,
             interface: 3, performance: 3, docs: 4}
```

```python
#!/usr/bin/env python3
import sys
import yaml  # pip install pyyaml

cfg = yaml.safe_load(open(sys.argv[1]))
for name, c in cfg["candidates"].items():
    failed = [g for g in cfg["gates"] if not c["gates"].get(g, False)]
    total = sum(cfg["weights"][k] * c["scores"][k] for k in cfg["weights"])
    low = [k for k, m in cfg["minimums"].items() if c["scores"][k] < m]
    status = "REJECT (gate)" if failed else ("REVIEW (minimum)" if low else "OK")
    print(f"{name:22} score {total:.2f}/5 ({total/5:.0%})  {status}  "
          f"{'gates failed: ' + ','.join(failed) if failed else ''}"
          f"{'below minimum: ' + ','.join(low) if low else ''}")
```

#### Total Cost of Ownership

Free to download does not mean free to own. Compare options by expected cost over the planned lifetime $T$ (in years):

$$C = C_{int} + T \cdot m + p_{fail} \cdot C_{fail}$$

where $C_{int}$ is integration effort, $m$ is yearly maintenance (upgrades, bug fixes, patches, monitoring), $p_{fail}$ is the probability of a serious failure or abandonment over the period, and $C_{fail}$ is the cost of recovering from it. Use consistent units such as engineer-days. Adopting beats building when:

$$C_{int}^{adopt} + T\, m^{adopt} + p^{adopt}_{fail} C^{adopt}_{fail} < C_{int}^{build} + T\, m^{build} + p^{build}_{fail} C^{build}_{fail}$$

For example, building a driver might cost 60 engineer-days to create and 10 per year to maintain, while adopting a package costs 15 to integrate and 8 per year to maintain, with a 20% chance over 3 years of abandonment that would cost 50 days to recover from. Over $T = 3$: build is $60 + 30 = 90$ plus a small failure term, and adopt is $15 + 24 + 0.2 \times 50 = 49$. The numbers are made up, but the exercise forces the assumptions into the open.

#### Adoption Modes

```mermaid
flowchart TD
    A[Candidate passed gates and trial] --> B{Does it need changes for your use?}
    B -->|No| C{Is the interface stable and standard?}
    C -->|Yes| D[Adopt as is: pin version, monitor]
    C -->|No| E[Adopt behind a wrapper node or adapter library]
    B -->|Yes, small| F[Upstream the patch; carry it as a local patch until merged]
    B -->|Yes, large| G{Is upstream active and receptive?}
    G -->|Yes| H[Collaborate upstream; temporary fork with a plan to converge]
    G -->|No| I[Fork and own it, or build a replacement]
    F --> E
    H --> E
```

---

### Integrating Safely

**Pin exact revisions.** Do not track a moving branch. Pin to a tag, or better, to a commit hash, in a version-controlled repositories file consumed by `vcstool`:

```yaml
# deps.repos
repositories:
  third_party/acme_lidar_driver:
    type: git
    url: https://github.com/acme/acme_lidar_driver.git
    version: 3f2c1ab9e0d6c8a1b2c3d4e5f60718293a4b5c6d   # commit pin, reviewed on 2026-09-30
```

```bash
vcs import src < deps.repos
vcs export --exact src > resolved.repos     # record exact revisions of a working tree
```

**Use an overlay workspace.** Keep third-party source packages in a separate workspace layered over the distribution install. This makes it clear which code is yours, which is third-party, and which is from the distribution.

**Mirror what you depend on.** For production builds, fetch sources and binaries from an internal mirror or artifact repository so that builds are reproducible and survive upstream deletion or tampering.

**Wrap behind your own interface.** Put a thin adapter node or library between the package and the rest of your system. The adapter converts to the message types and naming conventions your system uses, applies safety limits and plausibility checks, and is the only place that knows the package's specifics. Replacing the package then means rewriting one adapter.

**Keep local patches manageable.** Maintain patches as a branch of a fork or as a patch series with a clear commit message and an upstream issue link. Rebase on each upstream release, and contribute patches back where possible to reduce long-term drift.

**Isolate at runtime.** Run lower-trust packages in separate processes, under restricted users, in containers with limited capabilities, and with only the topics, files, and devices they need. Do not compose untrusted code into the same process as safety-relevant components.

**Test as a contract.** Turn your trial scenarios into permanent automated tests (bag replay, fault injection, performance budgets) that run on every upgrade of the dependency. These tests are what make later upgrades cheap.

**Protect the build.** Cache dependencies, disable network access in builds where possible, and fail builds that attempt to fetch unpinned content.

---

### Special Cases

| Category | Extra checks |
| --- | --- |
| **Interface (message/service) packages** | Stability of definitions across versions; who owns the definitions; compatibility with other packages that depend on them; changes alter the wire-compatibility of the type |
| **Hardware drivers** | Vendor support and firmware compatibility; kernel module or `udev` requirements; real-time behavior; behavior on disconnect and reconnect; calibration data handling; multiple-device support |
| **Algorithm libraries and perception** | Reproducibility; sensitivity to parameters; determinism; GPU and library version coupling; model and dataset licenses; behavior on out-of-distribution input |
| **Frameworks (navigation, manipulation, control)** | Plugin ecosystem; upgrade cadence and breaking changes; lock-in; the extent to which your code would depend on framework types |
| **Visualization and tooling plugins** | Run-time privileges; network exposure; whether they are needed on the robot at all |
| **Simulation assets** | Asset licenses; physical fidelity; maintenance of models for your distribution |
| **Closed-source or binary-only packages** | Distribution-specific binaries (tied to ABI and OS version); escrow or source-access terms; support commitments; inability to patch; end-of-support plan |
| **Machine-learning packages** | Weights and training-data provenance; export formats and runtime compatibility; hardware acceleration dependencies; reproducibility of results |
| **Python packages** | Isolation from the system Python; pinned versions; native extensions; supply-chain risks on package indexes |

---

### Red Flags and Green Flags

| Red flags | Green flags |
| --- | --- |
| No license, or a license that conflicts with your use | Clear permissive license with notices in files |
| Archived repository or "no longer maintained" notice | Active releases per ROS distribution; maintainers respond to issues |
| Only a `main` branch, no tags or releases | Tagged releases, changelog, listed in the distribution index |
| One contributor and no backup | Several active maintainers; organizational backing |
| No tests, or tests that do not run | CI on target distributions, with linters and tests visible |
| Fetches code at build time without pinning | Builds from source offline; pinned dependencies |
| Bundled binaries with no explanation | Source builds for everything, or documented binary provenance |
| Hard-coded topic and frame names | Remappable names, configurable frames, namespacing support |
| Crashes on malformed input | Handles missing and invalid input with diagnostics |
| No security contact or policy | `SECURITY.md`, private reporting channel, advisories |
| Claims quality level with no declaration or evidence | Quality declaration with verifiable justifications |
| Depends on unmaintained libraries | Dependencies as healthy as the package itself |
| Documentation only for a different distribution | Docs and examples for your distribution |

A single red flag is not always disqualifying, but several together usually are. Record each flag with its mitigation or acceptance.

---

### Worked Example (Hypothetical)

A team needs a driver for a new 3D LiDAR on a ROS 2 Lyrical robot. Candidates: the vendor's `acme_lidar_driver` and a community driver `open_lidar_driver`.

1. **Needs.** 10 Hz point clouds, `arm64` onboard computer, intensity and timestamp per point, namespaced multi-robot use, no network access at runtime.
2. **Gates.** Both have permissive licenses. The vendor driver has a Lyrical branch, and the community driver is released into the distribution. Both pass the distribution gate. The vendor package bundles a closed-source library, which the team's policy flags for review, so the team asks the vendor for the redistribution terms and support commitment.
3. **Deep review.** The vendor driver has weak tests and no security policy, and its CMake file downloads a firmware tool at build time. The community driver has a CI pipeline, tagged releases, three active maintainers, and a `SECURITY.md`. It hard-codes one frame name.
4. **Trial.** Both are run in a sandbox with recorded sensor traffic. The vendor driver uses less CPU and exposes more sensor features. The community driver drops packets under a burst test and needs a QoS parameter change.
5. **Decision.** Scores favor the community driver (see the scorecard above), but the vendor driver is needed for a hardware feature. The team decides to adopt the community driver for the main pipeline, behind an adapter node that remaps frames and validates timestamps, pinned by commit hash, and to evaluate the vendor driver separately for its extra feature, with the closed-source library confined to an isolated container and the firmware tool vendored from a reviewed copy.
6. **Monitoring.** The decision record lists the end-of-life date of the target distribution, subscribes the team to the project's releases, generates an SBOM for each release, and schedules a re-evaluation before the next distribution upgrade.

---

### Decision Record

Document each decision so that future maintainers understand why a package is there. A lightweight architecture decision record works well:

```markdown
# ADR-0042: Use open_lidar_driver for the 3D LiDAR

- Status: Accepted (2026-09-30)
- Context: Need 10 Hz point clouds on Lyrical/arm64; multi-robot namespacing required.
- Candidates: acme_lidar_driver (vendor), open_lidar_driver (community), in-house driver.
- Gates: licenses OK; Lyrical supported; distribution EOL May 2031; no known critical vulnerabilities.
- Scores: see scorecard.yaml (A 69%, B 75%); security and quality minimums reviewed.
- Decision: Adopt open_lidar_driver at commit 3f2c1ab behind lidar_adapter node.
- Risks and mitigations:
  - Hard-coded frame name -> remapped in adapter.
  - Packet loss under bursts -> QoS tuned; regression test with bag replay.
  - Bus factor 3 -> acceptable; fork plan documented.
- Exit plan: Replace by implementing the adapter against the vendor SDK (est. 15 engineer-days).
- Review date: before the next ROS distribution upgrade, or on any security advisory.
```

---

### Ongoing Governance

**Maintain an approved-dependency list.** Teams that allow any developer to add any dependency accumulate risk quickly. Require a lightweight review for new third-party packages, using the checklist in this document, and keep approved packages with their pinned versions and decision records.

**Track end-of-life dates.** Keep a calendar of the support dates for your ROS distribution, operating system, and each critical dependency. Plan upgrades before support ends, not after.

**Monitor vulnerabilities.** Run SBOM generation and vulnerability scans on a schedule and on each release. Subscribe to advisories and release notifications for critical dependencies. Define who triages findings and how quickly.

**Automate re-checks.** A scheduled CI job can re-run the repository-health script, license inventory, and scanners, and alert when a package becomes archived, a license changes, a new vulnerability is reported, or the last commit date crosses a threshold.

**Handle upgrades deliberately.** Upgrade dependencies in a branch, run the contract tests built during the trial, compare performance against the baseline, and review the changelog and diff of the dependency (especially build scripts and new transitive dependencies).

**Contribute back.** Reporting bugs, sending patches, and funding maintainers of critical packages reduces your long-term risk and improves the ecosystem you rely on.

**Plan for abandonment.** For each critical dependency, record the trigger (for example no release for 12 months, or distribution upgrade unsupported) and the response (fork, replace, or sponsor).

---

### Checklist

1. Requirements and constraints written down; "build it" and "use the standard package" included as alternatives.
2. License verified from files, including dependencies, assets, and model weights.
3. Distribution, OS, architecture, and middleware support confirmed; distribution end-of-life date noted.
4. No unmitigated critical defects or vulnerabilities; disputed entries investigated rather than assumed.
5. Maintenance evidence collected: recency, releases, responsiveness, contributors, bus factor, sponsorship.
6. Quality evidence verified: tests run, linters in CI, quality declaration claims checked, dependency quality considered.
7. Interface reviewed: standard types, QoS, parameters, remappable names, frames, lifecycle, composition.
8. Dependency tree reviewed, including non-ROS and build-time dependencies.
9. Security review done: provenance, build-time downloads, bundled binaries, runtime privileges, scans, SBOM.
10. Trial run in a clean build and a sandbox with your own data, performance measured, faults injected.
11. Scorecard, minimums, and adoption mode decided; decision record written.
12. Source pinned, mirrored, wrapped, and covered by contract tests.
13. Monitoring, upgrade, and exit plans in place with owners and dates.

**Conclusion**

Choosing third-party ROS packages is an engineering decision with long-term consequences for reliability, security, legal exposure, and upgrade cost. A disciplined approach starts with explicit requirements, rejects unsuitable candidates cheaply through gates, gathers evidence about maintenance, quality, design, dependencies, and security, and then verifies behavior by running the package against your own data in isolation. The decision is recorded, the source is pinned and wrapped, and the dependency is monitored for the rest of its life. Quality-level declarations, release and support schedules, and vulnerability-disclosure policies give useful structure, but they are claims to check. The strongest evidence is what you observe when you build, test, and stress the package yourself.

**Related Topics**

- REP-2004 quality levels in depth: writing and reviewing quality declarations
- ROS 2 release management: bloom, rosdistro, the build farm, and sync processes
- Dependency management with rosdep, rosdistro overlays, and custom rosdep rules
- Reproducible builds and artifact mirrors for ROS workspaces
- Software bills of materials (SPDX, CycloneDX) and vulnerability management for robotics
- Open source license compliance for robot products
- Supply-chain security frameworks (OpenSSF Scorecard, SLSA) applied to ROS packages
- Static analysis, sanitizers, fuzzing, and coverage for ROS 2 packages
- Wrapper and adapter design patterns for hardware and algorithm abstraction
- Forking, patch management, and upstream contribution workflows
- Upgrading across ROS 2 distributions: migration planning and compatibility testing
- Real-time and determinism evaluation of ROS 2 nodes
- Functional safety considerations when using third-party software (SOUP/COTS assessment)
- Vendor SDK and closed-source dependency management