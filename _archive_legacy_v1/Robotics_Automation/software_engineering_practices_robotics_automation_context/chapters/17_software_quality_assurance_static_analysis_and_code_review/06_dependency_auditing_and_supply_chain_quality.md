## Dependency Auditing and Supply Chain Quality


### Conceptual Overview

Dependency auditing is the systematic inspection of third-party libraries, packages, and transitive dependencies that a project pulls in, with the goal of identifying known vulnerabilities, license incompatibilities, malicious or compromised packages, and unmaintained code before it reaches production. Supply chain quality extends this concept beyond a single audit event into an ongoing discipline covering how dependencies are sourced, verified, pinned, updated, and monitored across the lifecycle of a project.

This domain has grown in importance because modern software — including robotics stacks built on ROS/ROS 2, Python tooling, and Node-based dashboards — routinely pulls in hundreds or thousands of transitive dependencies, any one of which can introduce a vulnerability, a license obligation, or (in documented supply-chain attacks) deliberately malicious code. In safety-relevant automation contexts, an unaudited dependency embedded in a control or telemetry pipeline represents both a security risk and a certification/compliance risk.

**Key Points**

- "Dependency auditing" typically refers to a point-in-time or CI-triggered scan; "supply chain quality" is the broader set of practices (provenance verification, reproducible builds, SBOMs, update policy) that make audits meaningful and sustainable.
- The threat model includes both **known-vulnerable code** (a library with a disclosed CVE) and **supply chain compromise** (an attacker publishing a malicious version of a legitimate package, or typosquatting a popular package name).

### The Software Bill of Materials (SBOM)

An SBOM is a formal, machine-readable inventory of every component (direct and transitive) in a software artifact, analogous to an ingredients list. Two dominant standard formats exist:

- **SPDX** (Software Package Data Exchange) — an ISO/IEC standard, widely used in license-compliance contexts.
- **CycloneDX** — originated in the OWASP ecosystem, with stronger native support for vulnerability and dependency-graph metadata.

```mermaid
flowchart TD
    A[Source code + lockfiles] --> B[SBOM generation tool]
    B --> C[SBOM document: SPDX or CycloneDX]
    C --> D[Vulnerability scanner cross-references CVE databases]
    C --> E[License compliance checker]
    C --> F[Archived as build artifact for audit trail]
    D --> G[CI gate: block on critical CVEs]
    E --> H[CI gate: block on disallowed licenses]
```

Generating an SBOM as a build artifact (rather than only running an ad hoc scan) matters because it creates a durable, versioned record of exactly what shipped in a given release — necessary for retroactive investigation if a dependency is disclosed as vulnerable after release.

### Tooling by Ecosystem

#### Python

**pip-audit** (maintained under the PyPA umbrella) checks installed or locked dependencies against the Python Packaging Advisory Database:

```bash
pip-audit -r requirements.txt
```

**`safety`** is a comparable commercial/open-source alternative with its own vulnerability database.

For SBOM generation:

```bash
cyclonedx-py requirements -i requirements.txt -o sbom.json
```

#### JavaScript/TypeScript (Node)

**npm audit** is built into the npm CLI and checks against the GitHub Advisory Database:

```bash
npm audit --audit-level=high
npm audit fix
```

`npm audit fix` should be used cautiously in CI — it can bump transitive versions in ways that alter behavior; many teams run `npm audit` as a report-only gate and handle fixes as a reviewed, separate PR rather than auto-merging.

**`npm sbom`** or the third-party **`cyclonedx-npm`** tool generate CycloneDX-format SBOMs from `package-lock.json`.

#### C++ (relevant to ROS/embedded stacks)

C++ lacks a centralized package registry equivalent to npm/PyPI, which complicates automated auditing. Common approaches:

- **Conan** or **vcpkg** as package managers expose dependency graphs that can be cross-referenced against the **OSV (Open Source Vulnerabilities) database**.
- **`osv-scanner`** (Google-maintained) is ecosystem-agnostic and can scan a `vcpkg.json`, `conanfile.txt`, or generic lockfile-adjacent manifest.

```bash
osv-scanner --lockfile=vcpkg.json
```

For ROS 2 workspaces specifically, dependency provenance is often traced through `rosdep` keys mapping to underlying system (apt) packages, meaning OS-level vulnerability scanning (e.g., `apt list --upgradable` combined with Debian Security Tracker data, or container-scanning tools below) is frequently the more practical audit surface than a pure C++-package-level scan. [Inference] This is a consequence of ROS's reliance on system package managers rather than a language-native dependency resolver.

#### Container Images

Since robotics deployments are frequently containerized (e.g., a Docker image bundling ROS 2, Python tooling, and compiled control binaries), image-level scanning is a critical complementary layer:

**Trivy** (Aqua Security) scans container images, filesystems, and IaC configs for vulnerabilities and misconfigurations:

```bash
trivy image --severity HIGH,CRITICAL my-robot-stack:latest
trivy image --format cyclonedx --output sbom.json my-robot-stack:latest
```

**Grype** (Anchore) is a comparable alternative, often paired with **Syft** for SBOM generation:

```bash
syft my-robot-stack:latest -o cyclonedx-json > sbom.json
grype sbom:sbom.json
```

### License Compliance Auditing

Beyond vulnerabilities, dependency audits must verify license compatibility — a GPL-licensed dependency pulled into a proprietary robotics control stack can create real legal exposure depending on how it is linked and distributed.

**`license-checker`** (npm ecosystem) and **`pip-licenses`** (Python) enumerate the license of every dependency:

```bash
pip-licenses --format=json --with-urls
```

A typical CI policy denylists copyleft licenses incompatible with the project's distribution model:

```yaml
# Example policy check (conceptual)
denied_licenses:
  - GPL-3.0
  - AGPL-3.0
allowed_licenses:
  - MIT
  - Apache-2.0
  - BSD-3-Clause
```

### Dependency Pinning and Update Strategy

**Key Points**

- **Lockfiles** (`package-lock.json`, `poetry.lock`, `Cargo.lock`, `conan.lock`) pin exact resolved versions of the full transitive graph, ensuring reproducible builds — without them, "vulnerability-free" results from an audit run today may not hold on tomorrow's fresh install of the same manifest.
- **Automated update bots** (Dependabot, Renovate) open PRs when new versions — particularly security patches — become available, converting dependency updates from a manual, easily-neglected task into a routine review workflow.

```yaml
# Renovate configuration example
{
  "extends": ["config:base"],
  "vulnerabilityAlerts": {
    "enabled": true,
    "schedule": ["at any time"]
  },
  "packageRules": [
    { "matchUpdateTypes": ["patch", "minor"], "automerge": true },
    { "matchUpdateTypes": ["major"], "automerge": false }
  ]
}
```

Auto-merging patch/minor updates while requiring manual review for major version bumps is a common, pragmatic middle ground [Inference] between security responsiveness and the risk of breaking changes reaching a control-system codebase unreviewed.

### Supply Chain Attack Vectors Relevant to Auditing

- **Typosquatting**: a malicious package with a name similar to a popular one (`reqeusts` vs `requests`) uploaded to a public registry, relying on developer typos.
- **Dependency confusion**: an attacker publishes a public package matching the name of a private internal package, exploiting misconfigured resolution order so the public (malicious) version is installed instead of the intended internal one.
- **Compromised maintainer accounts**: a legitimate, previously-trusted package receives a malicious update after its maintainer's publishing credentials are compromised.
- **Build-time script injection**: malicious `postinstall` scripts (npm) or `setup.py` code (Python) that execute arbitrary code during dependency installation, before any application code runs.

Mitigations tracked under supply chain quality practice include:

- Pinning to exact versions/hashes rather than version ranges for security-sensitive dependencies.
- Using registries with provenance attestation (e.g., npm's provenance statements, Sigstore-signed packages).
- Restricting or auditing install-time script execution (`npm install --ignore-scripts` in CI contexts where install scripts are not required).

### CI Integration Example

```yaml
name: dependency-audit
on: [pull_request, schedule]
jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Python dependency audit
        run: pip-audit -r requirements.txt
      - name: Node dependency audit
        run: npm audit --audit-level=high
      - name: Container image scan
        run: trivy image --exit-code 1 --severity CRITICAL my-robot-stack:latest
      - name: Generate SBOM artifact
        run: syft . -o cyclonedx-json > sbom.json
      - uses: actions/upload-artifact@v4
        with:
          name: sbom
          path: sbom.json
```

### Common Pitfalls

- **Auditing only direct dependencies**: the majority of real-world vulnerabilities are found in *transitive* dependencies several levels deep; scanners must operate on the fully resolved lockfile graph, not the top-level manifest.
- **Treating a clean scan as a permanent state**: a dependency audit is a snapshot; new CVEs are disclosed continuously against existing, unchanged code, which is why scheduled (not just PR-triggered) scans and update bots are necessary.
- **No triage/exception process**: blocking CI on every disclosed CVE without a severity- and exploitability-aware triage process leads either to permanently red pipelines or, more commonly, to teams disabling the audit step entirely out of frustration.
- **Ignoring container base-image drift**: an application's own dependencies can be fully audited and clean while the underlying OS base image (e.g., an outdated `ubuntu:20.04` layer) carries unpatched vulnerabilities — image scanning must cover the full layer stack, not just application-level packages.
- **License audits treated as one-time**: a compliant dependency graph today can become non-compliant after a routine version bump if the upstream project changes its license — a scenario that has occurred in real open-source projects — so license checks should run on every dependency change, not only at project inception.

**Related Topics**

- SLSA (Supply-chain Levels for Software Artifacts) framework and provenance attestation
- Reproducible builds and build hermeticity
- Sigstore/cosign for artifact and container image signing
- Vulnerability severity scoring (CVSS) and exploitability-aware triage (EPSS)
- Private package registry configuration to prevent dependency confusion attacks