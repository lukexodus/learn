## Secure Software Development and Software Supply Chain Security


Secure software development is the discipline of building security into every stage of the software lifecycle, from requirements to retirement. Software supply chain security extends that discipline to everything software depends on and travels through: third-party libraries, build systems, package registries, signing keys, container images, and update channels. Together they determine whether software can be trusted. This is a core capability of digital maturity, because organizations now run on software they largely did not write themselves.

**Key Points**

- Modern applications are mostly assembled, not written. Third-party and open-source components often make up the majority of a codebase, so risk is inherited through dependencies.
- Attackers now target the *pipeline* (source, build, distribution) as often as the application, because one compromise can reach many downstream consumers.
- Controls fall into three layers: **secure by design and coding** (fewer flaws), **verification** (find flaws early), and **supply chain integrity** (prove what was built, from what, by whom).
- Evidence-based trust relies on machine-readable artifacts: Software Bills of Materials (SBOMs), signed build provenance, and Vulnerability Exploitability eXchange (VEX) statements.
- Regulation has made this mandatory in many markets (EU Cyber Resilience Act, NIS2, US federal software attestation).
- Sustainability matters: fewer, better-maintained dependencies and long support periods reduce both risk and operational waste.

---

### 1. Foundations and Terminology

| Term | Meaning |
| --- | --- |
| **SDLC / Secure SDLC** | The software development lifecycle, with security activities and decision gates added at each phase |
| **Software supply chain** | All people, systems, code, and processes that contribute to producing and delivering software |
| **Artifact** | A built output (binary, package, container image, firmware) that is distributed or deployed |
| **Provenance** | Verifiable metadata describing how an artifact was produced: source revision, builder, build parameters, inputs |
| **SBOM** | Software Bill of Materials: a nested inventory of components in a piece of software |
| **VEX** | Vulnerability Exploitability eXchange: a statement of whether a known vulnerability is actually exploitable in a given product |
| **Attestation** | A signed statement about an artifact (for example "this image was built by workflow X from commit Y") |
| **Transitive dependency** | A dependency of a dependency, which the developer never directly selected |

### 2. Why It Matters: Landmark Incidents

| Incident | What happened | Lesson |
| --- | --- | --- |
| **SolarWinds Orion (2020)** | Attackers compromised the vendor's build environment and inserted a backdoor into legitimately signed updates | A valid signature proves who signed, not that the build was clean. Build integrity matters. |
| **Log4Shell, CVE-2021-44228 (2021)** | A remote code execution flaw in the widely embedded Log4j logging library | Organizations could not quickly answer "where do we use this?" This is the inventory/SBOM problem. |
| **xz-utils backdoor, CVE-2024-3094 (2024)** | A long-running social-engineering campaign against a maintainer led to a backdoor in release tarballs of a compression library, discovered before wide deployment | Maintainer trust and under-resourced open-source projects are attack surface. Release artifacts can differ from source. |
| **tj-actions/changed-files, CVE-2025-30066 (2025)** | A popular CI action was altered so that version tags pointed to malicious code that exposed pipeline secrets in logs | Mutable tags are unsafe. Pin CI actions to full commit hashes. |
| **npm credential-stealing worm campaigns (2025)** | Self-replicating malicious packages harvested publisher tokens and republished infected versions | Long-lived publish tokens and install-time scripts are high-risk. |

### 3. Secure Software Development Lifecycle (SSDLC)

The goal is to shift security left (cheaper to fix early) while still verifying right (in production).

```mermaid
flowchart LR
    A["1. Requirements<br/>Threat modeling, abuse cases"] --> B["2. Design<br/>Secure architecture review"]
    B --> C["3. Implementation<br/>Secure coding, code review"]
    C --> D["4. Verification<br/>SAST, SCA, DAST, fuzzing"]
    D --> E["5. Release<br/>Hardening, signing, SBOM"]
    E --> F["6. Operate and Respond<br/>Monitoring, patching, disclosure"]
    F -->|"feedback: incidents and findings"| A
```

| Phase | Key activities | Typical outputs |
| --- | --- | --- |
| **Requirements** | Classify data, define security and privacy requirements, write abuse cases, use OWASP ASVS (Application Security Verification Standard) as a requirement catalog | Security requirements, risk rating |
| **Design** | Threat modeling (STRIDE: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege), trust boundary analysis, least privilege, secure defaults, secrets-management design | Threat model, architecture decision records |
| **Implementation** | Secure coding standards, memory-safe languages where feasible, peer review, pre-commit secret scanning, dependency selection criteria | Reviewed, signed commits |
| **Verification** | Static analysis (SAST), software composition analysis (SCA), dynamic testing (DAST), fuzzing, IaC and container scanning, penetration testing | Findings backlog, quality gates |
| **Release** | Hardened build, reproducible build where possible, SBOM, provenance, signing, secure-by-default configuration | Signed artifacts plus attestations |
| **Operate and Respond** | Vulnerability monitoring, patch SLAs, coordinated vulnerability disclosure, incident response, end-of-life planning | Advisories, VEX, patch releases |

#### 3.1 Threat Modeling in Brief

A lightweight model answers four questions: *What are we building? What can go wrong? What are we going to do about it? Did we do a good job?* For each trust boundary crossing, apply STRIDE and record mitigations. For supply chain threats, add the pipeline itself (source host, CI runners, registry, signing keys) as assets in the model.

### 4. Frameworks, Standards, and Regulation

#### 4.1 Practice Frameworks

**NIST SSDF (Secure Software Development Framework, SP 800-218).** A set of outcome-oriented practices in four groups:

| Group | Purpose | Example practices |
| --- | --- | --- |
| **PO** Prepare the Organization | Roles, requirements, toolchains, secure environments | PO.1 security requirements, PO.3 supporting toolchains, PO.5 secure development environments |
| **PS** Protect the Software | Protect code and releases from tampering | PS.1 protect all forms of code, PS.2 release integrity verification, PS.3 archive releases and provenance data |
| **PW** Produce Well-Secured Software | Design, code, review, test | PW.1 secure design, PW.4 reuse well-secured components, PW.5 secure coding, PW.7 code review and analysis, PW.8 testing |
| **RV** Respond to Vulnerabilities | Ongoing identification and remediation | RV.1 identify and confirm vulnerabilities, RV.2 assess and remediate, RV.3 root-cause analysis |

NIST SP 800-218 defines SSDF version 1.1 and includes mappings from Executive Order 14028 Section 4e clauses to SSDF practices. A preliminary update (SSDF 1.2, SP 800-218r1) proposed two new practices: PO.6 for continuous process improvement and PS.4 for robust and reliable software updates. [Unverified: confirm whether SSDF 1.2 has been finalized, since the sources checked showed it as a draft with 1.1 still the final version.] [nist](https://csrc.nist.gov/projects/SSDF)[nist](https://csrc.nist.gov/csrc/media/presentations/2026/ssdf-and-devsecops-project/1.5a-ssdf_update-booth.pdf)

**OWASP SAMM (Software Assurance Maturity Model).** A prescriptive, measurable maturity model organized into five business functions (Governance, Design, Implementation, Verification, Operations), each with three security practices and three maturity levels.

**BSIMM (Building Security In Maturity Model).** A *descriptive* model derived from observing real organizations. It is useful for benchmarking against peers.

**Others.** Microsoft SDL, ISO/IEC 27034 (application security), ISO/IEC 27001:2022 Annex A controls on secure development life cycle and secure coding, IEC 62443-4-1 (secure product development in industrial settings), and CISA's *Secure by Design* principles (the vendor owns customer security outcomes, with transparency and accountable leadership).

#### 4.2 Supply Chain Frameworks

- **SLSA** (Supply-chain Levels for Software Artifacts, OpenSSF): graduated levels of build and provenance integrity.
- **NIST SP 800-161** (cyber supply chain risk management) and **SP 800-204D** (supply chain security in CI/CD for cloud-native applications).
- **OpenSSF Scorecard**: automated, scored checks of open-source project security posture.
- **in-toto** and **Sigstore**: attestation framework and signing ecosystem (covered in Section 7).

#### 4.3 Regulation and Compliance Drivers

| Instrument | Relevance |
| --- | --- |
| **EU Cyber Resilience Act (Regulation (EU) 2024/2847)** | Cybersecurity requirements for products with digital elements: secure by design, vulnerability handling, SBOM, support periods, CE marking |
| **EU NIS2 Directive (2022/2555)** | Essential and important entities must manage supply chain security and security in acquisition, development, and maintenance (Article 21) |
| **EU DORA (2022/2554)** | ICT third-party risk management for financial entities |
| **US Executive Order 14028 (2021) and successors** | Drove federal software attestation to SSDF practices. Federal requirements have been revised since 2025 [Unverified: confirm current OMB and CISA guidance]. |

**CRA timeline (verified).** From 11 September 2026 manufacturers must report actively exploited vulnerabilities and severe incidents to ENISA and national CSIRTs, with an early warning within 24 hours, via ENISA's Single Reporting Platform. Product security requirements and CE marking follow on 11 December 2027. The reporting duty covers products already on the market, and it continues after a product's support period ends. A breach of the reporting obligations may attract fines up to €15 million or 2.5% of worldwide annual turnover, whichever is higher. [Cyber Resilience Act Vulnerability Reporting Rules Take Effect on September 11 +3](https://pasqualepillitteri.it/en/news/15586/cyber-resilience-act-reporting-obligations-september-11)

| CRA reporting step | Deadline |
| --- | --- |
| Early warning (actively exploited vulnerability or severe incident) | Within 24 hours of becoming aware |
| Notification with initial assessment | Within 72 hours |
| Final report, vulnerability | Within 14 days after a corrective or mitigating measure is available |
| Final report, severe incident | Within one month of the incident notification |

Other CRA manufacturer duties relevant to development include a machine-readable SBOM covering at least top-level dependencies, a coordinated vulnerability disclosure policy, free security updates, and a support period generally of at least five years unless the product is expected to be used for less. Legal obligations vary by role and product scope, so confirm applicability with counsel.

### 5. Secure Coding Practices

**Principles:** validate input at trust boundaries, encode output for its context, use parameterized interfaces instead of string building, apply least privilege, fail securely, avoid rolling your own cryptography, and keep secrets out of source code. Memory-safe languages (Rust, Go, Java, C#, Python and others) remove entire vulnerability classes (buffer overflows, use-after-free) compared with C and C++.

**Example**

SQL injection, vulnerable versus parameterized:

```python
import sqlite3

# VULNERABLE: user input is concatenated into the query
def get_user_unsafe(conn: sqlite3.Connection, username: str):
    query = f"SELECT id, email FROM users WHERE username = '{username}'"
    return conn.execute(query).fetchone()

# Input:  ' OR '1'='1
# Result: WHERE username = '' OR '1'='1'  -> matches every row

# SAFER: parameterized query; the driver treats the value strictly as data
def get_user(conn: sqlite3.Connection, username: str):
    return conn.execute(
        "SELECT id, email FROM users WHERE username = ?", (username,)
    ).fetchone()
```

Secrets handling, hardcoded versus injected:

```python
import os

# BAD: credential committed to version control (persists in git history)
API_KEY = "sk_live_example_do_not_do_this"

# BETTER: read from the environment or a secrets manager at runtime
API_KEY = os.environ["PAYMENTS_API_KEY"]
```

**Common Pitfalls (coding)**

- Treating client-side validation as a security control.
- Logging sensitive data (tokens, personal data).
- Disabling TLS verification "temporarily."
- Using deprecated crypto (MD5, SHA-1 for integrity, ECB mode).
- Deserializing untrusted data with unsafe deserializers.

### 6. Application Security Testing

| Technique | What it analyzes | Strength | Limitation | Example tools |
| --- | --- | --- | --- | --- |
| **SAST** | Source code or bytecode | Early, pinpoints code location | False positives, language coverage | CodeQL, Semgrep |
| **SCA** | Third-party dependencies and known CVEs | Finds known-vulnerable components, license issues | Only known issues, reachability often unknown | OSV-Scanner, Dependency-Check, Grype |
| **DAST** | Running application via HTTP | Finds runtime and config issues | Late, limited coverage | OWASP ZAP |
| **IAST** | Instrumented runtime during tests | Accurate, in-context | Needs agents and test coverage | Vendor tools |
| **Fuzzing** | Program behavior under malformed input | Finds memory and logic bugs | Needs harnesses, compute | libFuzzer, AFL++, OSS-Fuzz |
| **Secret scanning** | Code and history | Prevents credential leaks | Entropy-based noise | Gitleaks, TruffleHog |
| **IaC / container scanning** | Terraform, Kubernetes manifests, images | Misconfiguration and OS-package CVEs | Policy tuning | Checkov, Trivy |

Treat scanner output as input to triage, not a verdict. Define **quality gates** (for example, block merges on newly introduced critical findings) and track findings to closure.

### 7. Software Supply Chain Security

#### 7.1 Attack Surface

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" aria-label="Software supply chain attack surface">
<title>Software Supply Chain Attack Surface (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Software Supply Chain Attack Surface (svg_diagram)</text>
<rect x="200" y="46" width="200" height="40" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="300" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Third-party dependencies</text>
<line x1="300" y1="86" x2="300" y2="128" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<rect x="30" y="130" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="100" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Source</text>
<text x="100" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Review, signed commits</text>
<rect x="230" y="130" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="300" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Build</text>
<text x="300" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Hermetic, provenance</text>
<rect x="430" y="130" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="500" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Registry</text>
<text x="500" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Signing, immutability</text>
<rect x="630" y="130" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="700" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Deploy</text>
<text x="700" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Verify before run</text>
<line x1="170" y1="165" x2="228" y2="165" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="370" y1="165" x2="428" y2="165" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="570" y1="165" x2="628" y2="165" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<circle cx="160" cy="130" r="11" fill="#c62828" />
<text x="160" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">T1</text>
<circle cx="400" cy="46" r="11" fill="#c62828" />
<text x="400" y="51" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">T2</text>
<circle cx="360" cy="130" r="11" fill="#c62828" />
<text x="360" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">T3</text>
<circle cx="560" cy="130" r="11" fill="#c62828" />
<text x="560" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">T4</text>
<circle cx="760" cy="130" r="11" fill="#c62828" />
<text x="760" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">T5</text>
<rect x="30" y="224" width="740" height="104" rx="6" fill="#f5f5f5" stroke="#9e9e9e" stroke-width="1" />
<text x="44" y="246" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">T1 Source: stolen maintainer credentials, malicious or unreviewed commits</text>
<text x="44" y="226" font-family="Arial, sans-serif" font-size="1" fill="#f5f5f5"> </text>
<text x="44" y="266" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">T2 Dependencies: typosquatting, dependency confusion, malicious maintainer takeover</text>
<text x="44" y="286" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">T3 Build: compromised CI runner or action, tampered build scripts, leaked tokens</text>
<text x="44" y="306" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">T4 Registry: artifact tampering, stolen publish token, mutable tags | T5 Deploy: unverified artifacts, poisoned base images</text>
</svg>

| Attack technique | Description | Primary mitigations |
| --- | --- | --- |
| **Typosquatting** | Malicious package with a near-identical name | Curated allow-lists, internal proxy, review of new dependencies |
| **Dependency confusion** | Public package with the same name as an internal one wins resolution | Scoped or namespaced packages, reserve internal names publicly, registry priority rules |
| **Maintainer or account takeover** | Stolen credentials or social engineering | MFA or phishing-resistant keys, trusted publishing, multi-maintainer review |
| **Malicious install scripts** | Code runs at install time | Disable lifecycle scripts by default, sandboxed installs |
| **Compromised build or CI** | Tampered runner, action, or script | Ephemeral runners, pinned actions, least-privilege tokens, provenance |
| **Release artifact differs from source** | Tarball or binary contains code absent from the repository | Reproducible builds, build from source, compare artifacts |
| **Poisoned base images** | Compromised upstream container layer | Minimal or distroless images, digest pinning, image signature verification |
| **AI-suggested nonexistent packages** | Assistants hallucinate package names that attackers then register | Verify package existence and reputation before adding dependencies |

#### 7.2 Dependency Management

- **Lock and pin.** Commit lockfiles, install from them in CI, and verify hashes.
- **Minimize.** Every dependency adds attack surface, update burden, and build cost. Prefer the standard library or a small audited component over a large framework for a small need.
- **Gate new versions.** Use update bots with a cooldown or minimum release age, so freshly published malicious versions are less likely to be adopted immediately (Dependabot and Renovate offer such settings; options vary by version).
- **Proxy and mirror.** Route all package traffic through an internal registry proxy that applies policy and caches known-good versions.

```bash
# Python: lock with hashes, then enforce hashes at install time
pip-compile --generate-hashes requirements.in -o requirements.txt
pip install --require-hashes -r requirements.txt

# npm: reproducible install from the lockfile, lifecycle scripts disabled
npm ci --ignore-scripts

# Go: verify downloaded modules against go.sum
go mod verify
```

Why dependency count matters, as a simple illustrative model. If a project has $n$ dependencies and each has an independent probability $p$ of being compromised or carrying an exploitable flaw in a given period, then the probability that at least one is affected is:

$$P_{\text{at least one}} = 1 - (1 - p)^{n}$$

For $p = 0.001$ and $n = 500$, $P \approx 0.39$. [Inference: the independence assumption is unrealistic, since shared maintainers and shared transitive components correlate risk, so treat this as an intuition aid, not a prediction.]

#### 7.3 SBOM

An SBOM lists the components (name, version, supplier, identifiers, relationships) that make up software, enabling rapid answers to "are we affected?" when a new vulnerability appears.

| Format | Notes |
| --- | --- |
| **SPDX** | Linux Foundation format, ISO/IEC 5962:2021, strong in licensing and compliance |
| **CycloneDX** | OWASP format (standardized as ECMA-424), strong in security use cases, supports VEX and services |

The NTIA "minimum elements" baseline includes: supplier name, component name, component version, other unique identifiers (for example Package URL, `purl`), dependency relationships, author of SBOM data, and timestamp. Guidance on minimum elements continues to evolve [Unverified: check the current CISA/NTIA revision].

```bash
# Generate a CycloneDX SBOM from a source directory (syntax may vary by tool version)
syft dir:. -o cyclonedx-json=sbom.cdx.json

# Scan the SBOM for known vulnerabilities and fail on high severity or above
grype sbom:sbom.cdx.json --fail-on high
```

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.6",
  "version": 1,
  "metadata": {
    "timestamp": "2026-10-03T08:00:00Z",
    "component": { "type": "application", "name": "orders-api", "version": "2.4.1" }
  },
  "components": [
    {
      "bom-ref": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1",
      "type": "library",
      "name": "log4j-core",
      "version": "2.17.1",
      "purl": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1"
    }
  ],
  "dependencies": [
    { "ref": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1", "dependsOn": [] }
  ]
}
```

**VEX** complements the SBOM. Many CVEs in a dependency are not exploitable in a given product (the vulnerable function is never called). A VEX statement records a status such as `not_affected`, `affected`, `fixed`, or `under_investigation`, with a justification. This cuts alert noise for consumers.

```json
{
  "@context": "https://openvex.dev/ns/v0.2.0",
  "@id": "https://example.com/vex/2026-001",
  "author": "Example PSIRT",
  "timestamp": "2026-10-03T09:00:00Z",
  "version": 1,
  "statements": [
    {
      "vulnerability": { "name": "CVE-2021-44228" },
      "products": [ { "@id": "pkg:oci/orders-api@sha256:<digest>" } ],
      "status": "not_affected",
      "justification": "vulnerable_code_not_in_execute_path"
    }
  ]
}
```

#### 7.4 Build Integrity and SLSA

SLSA defines how much confidence a consumer can place that an artifact was built from the claimed source by the claimed process. The Build track levels are:

| Level | Requirement | Protects against |
| --- | --- | --- |
| **Build L0** | No guarantees | None |
| **Build L1** | Provenance exists (even if unsigned or forgeable) | Mistakes, basic traceability |
| **Build L2** | Hosted build platform generates and signs provenance | Tampering after the build |
| **Build L3** | Hardened platform: isolated builds, signing material inaccessible to build steps, unforgeable provenance | Tampering during the build, cross-build contamination |

Later SLSA revisions add a Source track covering source-control practices [Unverified: confirm the current spec version and track structure at slsa.dev].

An in-toto statement carrying SLSA provenance (abbreviated):

```json
{
  "_type": "https://in-toto.io/Statement/v1",
  "subject": [
    { "name": "ghcr.io/example/orders-api", "digest": { "sha256": "<digest>" } }
  ],
  "predicateType": "https://slsa.dev/provenance/v1",
  "predicate": {
    "buildDefinition": {
      "buildType": "https://actions.github.io/buildtypes/workflow/v1",
      "externalParameters": { "workflow": ".github/workflows/release.yml" },
      "resolvedDependencies": [ { "uri": "git+https://github.com/example/orders-api", "digest": { "gitCommit": "<sha>" } } ]
    },
    "runDetails": { "builder": { "id": "https://github.com/actions/runner" } }
  }
}
```

**Build hardening checklist**

- Ephemeral, isolated build runners that are discarded after each job.
- Hermetic builds, with dependencies fetched only from pinned, verified sources and no network access at build time where feasible.
- **Reproducible builds**: the same source and toolchain yield bit-for-bit identical output, so independent parties can verify the artifact.
- Short-lived credentials via OpenID Connect (OIDC) federation instead of long-lived secrets stored in CI.
- Pin third-party CI actions and base images to immutable digests or full commit hashes.
- Least-privilege job permissions (read-only by default).

#### 7.5 Signing and Verification

**Sigstore** is an open signing ecosystem. **Fulcio** issues short-lived certificates bound to an OIDC identity, **Rekor** is a public transparency log of signing events, and **cosign** signs and verifies artifacts. "Keyless" signing removes long-lived private keys, which are a classic theft target. Other approaches include Notation (Notary Project) and TUF (The Update Framework) for secure update distribution.

Ecosystem-level provenance is also available: npm package provenance, PyPI Trusted Publishers and attestations (PEP 740), and Maven Central signature requirements. Details vary by registry and version.

Signing is useful only if it is *verified against an expected identity*. Verifying "any valid signature" lets an attacker sign with their own identity.

```bash
# Sign an image by digest (keyless, uses ambient OIDC identity in CI)
cosign sign --yes ghcr.io/example/orders-api@sha256:<digest>

# Verify: require a specific workflow identity and issuer
cosign verify ghcr.io/example/orders-api@sha256:<digest> \
  --certificate-identity "https://github.com/example/orders-api/.github/workflows/release.yml@refs/tags/v2.4.1" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com"
```

#### 7.6 Source and Repository Controls

- Enforce branch protection: required reviews, status checks, no force-push, protected tags.
- Require MFA (preferably phishing-resistant WebAuthn keys) for maintainers and bots.
- Use CODEOWNERS for sensitive paths (CI workflows, build scripts, dependency manifests).
- Enable push protection for secret scanning.
- Sign commits and tags where policy requires attribution.

#### 7.7 Deployment-Time Enforcement

Verification should happen where artifacts are consumed. In Kubernetes, admission controllers (for example Kyverno, OPA Gatekeeper, or the Sigstore policy-controller) can reject images lacking a valid signature, required provenance, or an SBOM attestation. Deploy by immutable digest rather than mutable tag, and block deployment of versions older than the currently approved one to resist rollback to a vulnerable release.

#### 7.8 Vulnerability Prioritization

CVSS severity alone overestimates urgency. Combine signals:

| Signal | Meaning |
| --- | --- |
| **CVSS** | Technical severity |
| **EPSS** | Predicted probability of exploitation in the wild |
| **CISA KEV** | Known Exploited Vulnerabilities catalog (confirmed active exploitation) |
| **Reachability / VEX** | Whether vulnerable code is actually reachable in your product |
| **Asset criticality** | Business impact and exposure |

A conceptual prioritization score (illustrative, organization-specific weights):

$$\text{Priority} = w_1 \cdot \text{CVSS} + w_2 \cdot \text{EPSS} + w_3 \cdot \text{KEV} + w_4 \cdot \text{Exposure}$$

[Inference: no standard weighting exists. Calibrate against your own incident history.] Anything on KEV with internet exposure typically warrants emergency handling.

### 8. Vulnerability Disclosure and Response

- **Coordinated vulnerability disclosure (CVD):** publish a policy, a contact channel (a `SECURITY.md` file and a `/.well-known/security.txt` file per RFC 9116), and expected response times.
- **Advisories:** request CVE identifiers via a CNA (CVE Numbering Authority) or platform security advisories, and publish fixed-version information and VEX.
- **PSIRT (Product Security Incident Response Team):** owns triage, severity assessment, remediation coordination, and regulatory reporting.
- **Regulatory clock:** under the CRA, awareness of an actively exploited vulnerability starts the 24-hour early-warning clock, so runbooks, contacts, and the reporting platform must be rehearsed in advance.
- **Root cause analysis:** feed every incident back into threat models, tests, and coding standards (SSDF RV.3).

### 9. Digital Maturity and Sustainability Perspective

**Illustrative maturity scale** [Inference: synthesized for teaching, not a standardized model]

| Level | Description | Typical capabilities |
| --- | --- | --- |
| **1 Ad hoc** | Reactive, individual-dependent | Occasional scans, no dependency inventory |
| **2 Managed** | Basic practices in CI | SAST/SCA in pipelines, lockfiles, branch protection, SBOM generation |
| **3 Defined** | Standardized across teams | Threat modeling standard, SLSA Build L2, signed artifacts, VEX, policy as code |
| **4 Measured** | Metrics-driven, enforced | Patch SLAs, SLSA Build L3, admission-time verification, upstream provenance checks |
| **5 Optimizing** | Continuously improving | Reproducible builds, automated attestation consumption, contributions to upstream security |

**Suggested metrics**

| Metric | Why it matters |
| --- | --- |
| Mean time to remediate (by severity) | Responsiveness |
| % of builds with signed provenance | Build integrity coverage |
| % of deployed artifacts with SBOM | Inventory completeness |
| Dependency freshness and count | Maintenance burden and exposure |
| OpenSSF Scorecard result for critical repos | Hygiene benchmark |
| Time to answer "where is component X used?" | Incident readiness (Log4Shell-style test) |

**Sustainability considerations**

- **Maintainability as security:** unmaintained or abandoned components become unfixable risk. Track project health (release cadence, maintainer count) when selecting dependencies.
- **Lean dependency graphs:** fewer dependencies reduce attack surface, patch churn, build time, storage, and compute use.
- **Efficient pipelines:** use incremental scanning, caching, and risk-based scan scheduling instead of exhaustively re-running every tool on every commit, which lowers CI compute and energy use. [Inference: savings depend on pipeline design and are rarely measured precisely.]
- **Lifecycle planning:** define support periods and end-of-life policies up front. Regulations like the CRA make long-term security updates an obligation rather than an option.
- **Open-source stewardship:** critical infrastructure often depends on a few volunteers. Contributing time, funding, or patches upstream is a risk-reduction investment.
- **Digital trust:** SBOMs, signed provenance, and transparent disclosure let customers and regulators verify claims instead of taking them on faith.

```bash
# Quick hygiene benchmark of an open-source repository with OpenSSF Scorecard
scorecard --repo=github.com/example/orders-api
# Checks include Branch-Protection, Code-Review, Pinned-Dependencies,
# Signed-Releases, Token-Permissions, Vulnerabilities, Dangerous-Workflow
```

### 10. Worked Example: End-to-End Secure Release Pipeline

```mermaid
flowchart TD
    PR["Pull request: signed commits, 2 reviews, CODEOWNERS"] --> CI["CI checks: SAST, SCA, secret scan, IaC scan"]
    CI --> B["Hermetic build on ephemeral runner"]
    B --> S["Generate SBOM"]
    B --> P["Generate SLSA provenance"]
    S --> SIGN["Sign image and attach attestations (cosign keyless)"]
    P --> SIGN
    SIGN --> REG["Registry: immutable digest"]
    REG --> ADM{"Admission policy verifies signature, identity, provenance"}
    ADM -->|pass| RUN["Deploy to production"]
    ADM -->|fail| REJ["Reject and alert security team"]
```

**Example**

A GitHub Actions workflow implementing the main controls. Replace placeholders with real values, and check each action's current documentation, since inputs and behavior vary by version.

```yaml
name: secure-release
on:
  push:
    tags: ["v*"]

permissions:
  contents: read            # default: read-only for every job

jobs:
  build:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write       # push image to the registry
      id-token: write       # OIDC token for keyless signing
      attestations: write   # build provenance attestation
    steps:
      - uses: actions/checkout@<FULL_COMMIT_SHA>        # pin to a commit SHA, not a mutable tag
        with:
          persist-credentials: false

      - name: Scan source and dependencies
        uses: aquasecurity/trivy-action@<FULL_COMMIT_SHA>
        with:
          scan-type: fs
          severity: HIGH,CRITICAL
          exit-code: "1"

      - uses: docker/login-action@<FULL_COMMIT_SHA>
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Build and push image
        id: build
        uses: docker/build-push-action@<FULL_COMMIT_SHA>
        with:
          push: true
          tags: ghcr.io/${{ github.repository }}:${{ github.ref_name }}

      - name: Generate SBOM
        uses: anchore/sbom-action@<FULL_COMMIT_SHA>
        with:
          image: ghcr.io/${{ github.repository }}@${{ steps.build.outputs.digest }}
          format: cyclonedx-json
          output-file: sbom.cdx.json

      - name: Attest build provenance
        uses: actions/attest-build-provenance@<FULL_COMMIT_SHA>
        with:
          subject-name: ghcr.io/${{ github.repository }}
          subject-digest: ${{ steps.build.outputs.digest }}
          push-to-registry: true

      - uses: sigstore/cosign-installer@<FULL_COMMIT_SHA>

      - name: Sign image and attach SBOM attestation
        run: |
          IMAGE="ghcr.io/${{ github.repository }}@${{ steps.build.outputs.digest }}"
          cosign sign --yes "$IMAGE"
          cosign attest --yes --type cyclonedx --predicate sbom.cdx.json "$IMAGE"
```

**Output**

An abbreviated, representative result of verifying the signed image (exact text varies by cosign version):

```plaintext
Verification for ghcr.io/example/orders-api@sha256:<digest> --
The following checks were performed on each of these signatures:
  - The cosign claims were validated
  - Existence of the claims in the transparency log was verified offline
  - The code-signing certificate was verified using trusted certificate authority certificates
```

A verification against the wrong expected identity fails, which is the desired behavior:

```plaintext
Error: none of the expected identities matched what was in the certificate
```

**Conclusion**

Secure development reduces the number of flaws you introduce. Supply chain security proves the integrity of what you ship and what you consume. Mature organizations combine both: threat modeling and secure coding at the start, layered automated testing, a lean and pinned dependency graph, hermetic and attested builds, signed artifacts verified at deploy time, and a rehearsed disclosure and response process. Regulation such as the EU Cyber Resilience Act turns these from best practices into legal obligations, and sustainable practice (fewer dependencies, defined support lifecycles, upstream stewardship) keeps the security posture maintainable over time.

**Common Pitfalls**

- Generating an SBOM but never using it to answer inventory or incident questions.
- Signing artifacts without verifying the expected signer identity at deploy time.
- Pinning to version tags (mutable) instead of digests or commit hashes.
- Long-lived publish tokens and cloud keys stored in CI secrets instead of OIDC federation.
- Treating CVSS as a priority list, producing alert fatigue and ignoring genuinely exploited issues.
- Scanning only first-party code and ignoring build scripts, CI workflows, and base images.
- No process for the regulatory reporting clock, discovered only after an incident.

**Related Topics**

- Threat modeling methods (STRIDE, PASTA, attack trees)
- OWASP Top 10, ASVS, and SAMM assessments
- SLSA Source track and in-toto attestations
- Sigstore internals (Fulcio, Rekor, TUF root of trust)
- Reproducible builds and bootstrappable toolchains
- Container and Kubernetes supply chain security (admission control, distroless images)
- Policy as code (OPA/Rego, Kyverno, CEL)
- CSAF and VEX automation for vulnerability communication
- EU Cyber Resilience Act conformity assessment and the ENISA Single Reporting Platform
- Open-source program offices (OSPOs) and open-source sustainability funding
- Secure development of AI and machine learning systems (model and data supply chain, SP 800-218A)