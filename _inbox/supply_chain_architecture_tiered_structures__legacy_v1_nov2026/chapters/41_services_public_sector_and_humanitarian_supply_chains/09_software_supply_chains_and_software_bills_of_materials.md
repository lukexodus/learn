## Software Supply Chains and Software Bills of Materials


### Scope and Purpose

A **software supply chain** is the end-to-end set of people, processes, code, tools, infrastructure and third-party components that produce, deliver and operate a piece of software. It has the same tiered structure as a physical supply chain: a finished product depends on direct suppliers, who depend on their own suppliers, and so on. Each tier adds risk that the buyer at the top rarely sees directly.

A **Software Bill of Materials (SBOM)** is a formal, machine-readable inventory of the components that make up a piece of software, together with their relationships. It is the software equivalent of a multi-level (indented) Bill of Materials. It gives buyers and operators a "where-used" capability: when a flaw is found in a component, they can find every product that contains it.

This reference covers:

- the tiered anatomy of software supply chains
- the threat landscape
- SBOM data models and formats
- generation and exchange
- vulnerability handling with VEX
- integrity and provenance
- regulation
- applications in services, public-sector and humanitarian settings
- metrics, limitations and an implementation roadmap

**Key Points**

- A software supply chain is a tiered dependency network. Most of its volume is transitive (Tier 2 and deeper) and invisible without tooling.
- An SBOM is an inventory, not a vulnerability report. Its value comes from being accurate, complete, current, authenticated and machine-processable.
- SBOMs answer "what is inside?". VEX answers "does this flaw actually affect me?". Provenance and attestations (SLSA, in-toto, Sigstore) answer "how was it built, and by whom?".
- Regulation has shifted in 2026. The EU Cyber Resilience Act (CRA) is phasing in, CISA published new SBOM minimum elements, and US federal attestation mandates were rescinded in favour of risk-based, contract-driven requirements.

### Software Supply Chains as Tiered Structures

Physical supply chains use Tier-1, Tier-2 and Tier-N supplier terminology. Software chains map onto it directly.

| Physical supply chain concept | Software supply chain equivalent |
| --- | --- |
| Finished good / OEM | Deployed application, SaaS service or firmware image |
| Tier-1 supplier | Commercial vendor, integrator, managed service provider (MSP), in-house platform team |
| Tier-2 supplier | Direct dependencies: libraries, frameworks, container base images, SDKs |
| Tier-N supplier | Transitive dependencies, build tools, compilers, package managers, plugins |
| Multi-level / indented BOM | SBOM with dependency relationships (tree or directed graph) |
| Where-used query | "Which of my systems contain `log4j-core` < 2.17.1?" |
| Product recall | Emergency patch campaign after a critical CVE |
| Certificate of conformance | Signed attestation, SLSA provenance, secure development attestation |
| Lot / batch traceability | Artifact digest, build ID, provenance record |
| Counterfeit parts | Typosquatted, dependency-confused or trojanized packages |
| Supplier audit | Software composition analysis (SCA), OpenSSF Scorecard, vendor questionnaire |
| Concentration risk | Single maintainer, single registry or single cloud region dependency |

Software chains differ from physical ones in four ways that matter architecturally:

1. **Near-zero marginal cost of adding a supplier.** A single package-manager command can add dozens of transitive suppliers.
2. **Rapid mutation.** Components can change daily or hourly, whereas a physical part number changes rarely.
3. **Shared substrate.** The same open-source component appears across thousands of products, so one flaw has systemic reach.
4. **Build-time and run-time supply chains differ.** What was compiled, what was packaged and what is running can all diverge.

(svg_diagram) The diagram below shows the tiered structure and the direction of artifact and SBOM flow.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="100%" role="img" aria-labelledby="tiered-title">
<title id="tiered-title">Tiered Software Supply Chain and SBOM Flow (svg_diagram)</title>
<rect width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Tiered Software Supply Chain and SBOM Flow (svg_diagram)</text>
<rect x="20" y="52" width="160" height="120" rx="8" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="100" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier N (N ≥ 3)</text>
<text x="100" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Transitive deps,</text>
<text x="100" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">build tools, base</text>
<text x="100" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">images, plugins</text>
<text x="100" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">SBOM fragments</text>
<rect x="220" y="52" width="160" height="120" rx="8" fill="#fed7aa" stroke="#9a3412" stroke-width="1.5" />
<text x="300" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 2</text>
<text x="300" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Direct dependencies:</text>
<text x="300" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">libraries, frameworks,</text>
<text x="300" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">SDKs, OSS projects</text>
<text x="300" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7c2d12">Component SBOMs</text>
<rect x="420" y="52" width="160" height="120" rx="8" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="500" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 1</text>
<text x="500" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Software producer:</text>
<text x="500" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">vendor, integrator,</text>
<text x="500" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">SaaS, MSP</text>
<text x="500" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e3a8a">Product SBOM + VEX</text>
<rect x="620" y="52" width="160" height="120" rx="8" fill="#bbf7d0" stroke="#14532d" stroke-width="1.5" />
<text x="700" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Tier 0</text>
<text x="700" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Acquirer / operator:</text>
<text x="700" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">agency, NGO, hospital,</text>
<text x="700" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">service provider</text>
<text x="700" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#14532d">Ingest, match, act</text>
<line x1="182" y1="112" x2="218" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="382" y1="112" x2="418" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="582" y1="112" x2="618" y2="112" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<rect x="20" y="196" width="760" height="44" rx="6" fill="#e5e7eb" stroke="#6b7280" stroke-width="1.2" stroke-dasharray="5 3" />
<text x="400" y="223" text-anchor="middle" font-family="sans-serif" font-size="12.5" fill="#111827">Shared infrastructure at every tier: source host · CI/CD · package registry · signing service</text>
<rect x="20" y="262" width="760" height="52" rx="6" fill="#f3f4f6" stroke="#4b5563" stroke-width="1.2" />
<text x="400" y="284" text-anchor="middle" font-family="sans-serif" font-size="12.5" fill="#111827">What should reach Tier 0 with each release:</text>
<text x="400" y="303" text-anchor="middle" font-family="sans-serif" font-size="12.5" fill="#111827">software artifact + signed SBOM + VEX statements + provenance attestation</text>
</svg>

### Threat Landscape and Attack Surface

Supply chain attacks exploit trust relationships between tiers. Attackers compromise a supplier once and reach many downstream consumers.

#### Attack Categories

| Category | Mechanism | Typical control |
| --- | --- | --- |
| Compromised source | Malicious commit, stolen maintainer credentials, hostile maintainer takeover | Branch protection, mandatory review, 2FA/hardware keys, signed commits |
| Compromised build | Tampered CI runner, poisoned build script, injected build step | Hardened, ephemeral, isolated builds; SLSA Build track; reproducible builds |
| Compromised distribution | Registry account takeover, mirror poisoning, tampered update channel | Artifact signing, digest pinning, trusted publishing |
| Dependency confusion / typosquatting | Public package shadows an internal name, or a look-alike name | Scoped namespaces, registry allow-lists, internal proxy |
| Vulnerable dependency | Known flaw in an included component | SBOM + vulnerability matching + VEX + patch process |
| Malicious dependency | Package intentionally contains malware or a backdoor | Package behaviour analysis, delayed adoption windows, scorecards |
| Compromised CI integrations | Third-party CI actions or plugins leak secrets | Pin actions to commit digests, least-privilege tokens |
| Abandoned or unmaintained components | No security fixes, orphaned project | End-of-life tracking, maintainer-health metrics |

#### Representative Incidents

Figures and details vary by source and should be verified against primary reports.

| Incident | Year | Why it matters for tiered structures |
| --- | --- | --- |
| SolarWinds Orion (SUNBURST) | 2020 | Build-system compromise of a Tier-1 vendor propagated a trojanized update to many government and enterprise customers. |
| Codecov Bash Uploader | 2021 | A tampered script in a widely used developer tool exfiltrated CI secrets from downstream users. |
| Kaseya VSA | 2021 | Compromise of MSP management software enabled ransomware at the MSP's downstream customers (a services-tier risk). |
| Log4Shell (CVE-2021-44228) | 2021 | A ubiquitous, deeply transitive logging library exposed how few organizations could answer "where do we use it?". |
| 3CX desktop app | 2023 | Reported cascading compromise: one vendor's trojanized software led to compromise of another vendor's product. |
| xz Utils backdoor (CVE-2024-3094) | 2024 | Multi-year social engineering of a maintainer, caught before wide deployment. It shows single-maintainer concentration risk. |
| tj-actions/changed-files (CVE-2025-30066) | 2025 | A compromised CI action exposed secrets in many repositories' pipelines. |
| npm self-propagating worm campaigns | 2025 | Reported worm-like malware spread by hijacking maintainer publishing credentials. |

**Key Points**

- Most incidents reach the victim through a tier the victim never contracted with.
- Detection time is dominated by the inventory question: "Do we run this component, and where?" SBOMs are designed to shorten that step.

### Dependency Graphs and Exposure Mathematics

A software product $s$ can be modelled as a directed graph $G=(V,E)$. Vertices $V$ are components (packages, libraries, base-image layers, services). An edge $(u,v)\in E$ means that $u$ requires $v$ for operation. This matches the 2026 CISA wording of a dependency relationship as one component being necessary for the operation of another.

The set of everything a product transitively contains is the reachable set (transitive closure):

$$\text{Reach}(s)=\{\,v\in V \mid \text{there exists a path } s \rightsquigarrow v\,\}$$

The "where-used" query for a vulnerable component $c$ over a portfolio $S$ of products is:

$$\text{Exposed}(c)=\{\,s\in S \mid c\in \text{Reach}(s)\,\}$$

If the SBOM omits transitive edges, $\text{Reach}$ is under-approximated and $\text{Exposed}(c)$ misses real exposure. This is why the 2026 CISA minimum elements removed the "minimum depth" allowance and expect transitive coverage.

**Coverage and completeness** can be tracked as:

$$\text{Coverage}=\frac{|V_{\text{declared}}\cap V_{\text{actual}}|}{|V_{\text{actual}}|}$$

**Aggregate exposure probability.** If a product has $n$ components and each independently has probability $p$ of carrying an unpatched critical flaw in a given period:

$$P(\ge 1\text{ flaw})=1-(1-p)^n$$

**Example (illustrative values only).** With $n=1200$ and $p=0.002$, $P=1-0.998^{1200}\approx 0.909$. Even with a low per-component rate, a large transitive tree makes at least one flaw likely, which is why triage (VEX, reachability, exploitability data) matters as much as inventory.

### SBOM Fundamentals

#### What an SBOM Contains

An SBOM records, for each component, who produced it, what it is called, which version, how to identify it unambiguously, its integrity hash, its licence, and how it relates to other components. It also records metadata about the SBOM itself: who authored it, with which tool, when, in which format and lifecycle context.

#### Primary Use Cases

- **Vulnerability management:** match components against vulnerability databases (NVD, OSV, GitHub Advisory, EUVD, vendor feeds).
- **Incident response:** rapid where-used queries during zero-day events.
- **Licence compliance:** machine-readable licence identifiers (SPDX licence expressions).
- **Procurement and due diligence:** compare suppliers, set contractual transparency requirements.
- **Regulatory evidence:** technical documentation under the EU CRA and medical-device cybersecurity rules.
- **Lifecycle management:** end-of-life and end-of-support tracking.
- **Integrity verification:** hashes and signatures to detect tampering.

#### SBOM Types by Lifecycle Stage

| Stage ("generation context") | Source of data | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Before build (source) | Manifests, lockfiles, repository | Early, cheap, shows developer intent | May miss what actually ships; build-time substitutions missed |
| Build | Build system as the artifact is assembled | Generally the highest fidelity | Requires build-system integration |
| After build (analysis) | Binary, container image or filesystem scanning | Works when the build is not controlled | Limited by static-analysis heuristics; stripped or statically linked code is hard |
| Deployed / runtime | Observed installed or loaded components | Reflects what is truly running | Environment-specific; larger volume |

[Inference] Mature programs often hold several SBOMs per release (source, build, analysed) and reconcile them. Discrepancies between them are themselves a useful integrity signal.

### CISA 2026 Minimum Elements

On July 29, 2026, CISA, the NSA, the FBI and fifteen international partner agencies released *2026 Minimum Elements for a Software Bill of Materials*. It replaces the 2021 NTIA baseline. It followed a draft published for public comment in August 2025, and incorporates feedback from more than 90 public comments. [cisa updates sbom guidance with ten new data fields +3](https://www.paubox.com/blog/cisa-updates-sbom-guidance-with-ten-new-data-fields)

The 2026 guidance adds 10 required data fields and splits the data into two categories, SBOM Metadata and Component Data. The practical consequences are summarised below; consult the primary CISA publication for authoritative definitions. [fossa](https://fossa.com/blog/cisa-releases-2026-minimum-sbom-elements/)

#### SBOM Metadata Elements

| Element | Purpose |
| --- | --- |
| SBOM Author | Entity that produced the SBOM. This is not the tool, and it is distinct from the component producer. |
| SBOM Author Signature (new) | Digital signature attributable to the author, so recipients can check origin and integrity. |
| SBOM Data Format Name and Version (new) | Identifies SPDX or CycloneDX and the spec version for correct parsing. |
| SBOM Generation Context (new) | Lifecycle phase at generation (before build, build, after build), which indicates likely completeness. |
| SBOM Tool Name and Version (new) | Tool used to generate or amend the SBOM, which aids reproducibility and quality triage. |
| SBOM Version (new) | Marks revisions of the SBOM relative to prior versions (or the first). |
| SBOM Timestamp | Time of generation. Reported to require RFC 9557 conformance. |

#### Component Data Elements

| Element | Notes |
| --- | --- |
| Component Producer | Renames the 2021 "Supplier Name" to remove ambiguity between distributor and original producer. Components with no clear producer must be marked as unknown provenance. |
| Component Name | Multiple entries permitted for alternate names. |
| Component Version | Marked unknown if the producer supplies none. |
| Component Identifiers | At least one machine-processable identifier per component (for example PURL or CPE). |
| Component Hash Value and Algorithm (new) | Cryptographic hash of an executable component artifact, plus the algorithm used. |
| Component License (new) | Licence identifier(s), ideally SPDX licence identifiers or expressions. |
| Dependency Relationship | One component being necessary for the operation of another. |

#### Practices and Processes

- **Coverage:** an SBOM should include all components that make up the target software, including transitive dependencies, with no minimum depth. Linked SBOMs for subcomponents are allowed if the recipient can access them. [fossa](https://fossa.com/blog/cisa-releases-2026-minimum-sbom-elements/)
- **Unknowns:** the guidance distinguishes information genuinely unknown to the author from information known but deliberately withheld. Authors need a process for recipients to ask about redacted data.
- **Machine-processable formats:** SWID tags are no longer mentioned as an SBOM format, leaving SPDX and CycloneDX. [fossa](https://fossa.com/blog/cisa-releases-2026-minimum-sbom-elements/)
- **Frequency and delivery:** a new SBOM per build or release, with access control considerations folded into distribution and delivery.
- **AI systems:** AI-specific requirements were not folded into the baseline. Separate G7 guidance, *Software Bill of Materials for AI*, was issued in May 2026 as a supplement. [paubox](https://www.paubox.com/blog/cisa-updates-sbom-guidance-with-ten-new-data-fields)

**Key Points**

- The 2026 baseline pushes SBOMs toward authenticated, transitive, machine-processable and tool-traceable artifacts.
- Terminology changed ("Supplier" → "Component Producer", "Author of SBOM Data" → "SBOM Author"). Contract language written against the 2021 NTIA wording should be reviewed.

### SBOM Formats and Identifiers

#### SPDX and CycloneDX

| Aspect | SPDX | CycloneDX |
| --- | --- | --- |
| Steward | Linux Foundation (SPDX project) | OWASP Foundation / Ecma TC54 |
| Origin focus | Licence compliance and provenance | Application security and risk |
| Current generations | 2.3 and 3.0.x (profile-based model; tool support for 3.0.1 is appearing) | 1.6 (ratified as ECMA-424, 1st ed.) and 1.7 (released October 2025) |
| Serializations | JSON, JSON-LD (3.x), YAML, RDF, tag-value | JSON, XML, Protocol Buffers |
| Relationship model | Typed relationships between elements (`DEPENDS_ON`, `CONTAINS`, `BUILD_TOOL_OF`, …) | `dependencies` graph plus `compositions` and `services` |
| Beyond software | Profiles for build, AI, dataset, security, licensing | Native support for services (SaaSBOM), ML-BOM, cryptography (CBOM), VEX, attestations |
| Notable 1.7 / 3.x features | Profile-based extensibility | Citations element, expanded cryptography support (CBOM), provenance-related fields [fossa](https://fossa.com/blog/whats-new-cyclone-dx-1-7/) |

[Inference] Neither format is strictly superior. Choice usually follows tooling, regulator or customer expectations, and whether licence or security use cases dominate. Many organizations generate one and convert the other for specific consumers. Conversion can lose fidelity, so validate round-trips.

#### Component Identification

| Identifier | Description | Example |
| --- | --- | --- |
| PURL (Package URL) | Ecosystem-aware, version-specific package locator | `pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1` |
| CPE | NVD-oriented vendor/product/version naming | `cpe:2.3:a:apache:log4j:2.17.1:*:*:*:*:*:*:*` |
| SPDX licence identifier / expression | Standard licence names and combinations | `Apache-2.0`, `MIT OR GPL-2.0-only` |
| Cryptographic hash | Artifact fingerprint | SHA-256 or SHA-512 digest of a JAR, wheel or binary |
| SWHID (Software Heritage ID) | Content-addressed source identifier | `swh:1:rev:…` |
| bom-ref / SPDXID | Document-internal reference for relationships | `pkg:maven/...` or `SPDXRef-Package-...` |

PURL is generally preferred for open-source vulnerability matching (OSV and others index by PURL or ecosystem). CPE remains important for NVD correlation and for commercial or system software that lacks a package ecosystem. Carrying both often improves match rates.

**Example**

A minimal CycloneDX JSON document covering the principal 2026 elements (field paths are [Inference] mappings, because tool and spec version determine exact placement, and CISA does not mandate specific JSON paths):

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.6",
  "serialNumber": "urn:uuid:3e671687-395b-41f5-a30f-a58921a69b79",
  "version": 1,
  "metadata": {
    "timestamp": "2026-11-15T08:30:00Z",
    "lifecycles": [ { "phase": "build" } ],
    "authors": [ { "name": "Example Health Platform Team" } ],
    "tools": {
      "components": [
        { "type": "application", "name": "syft", "version": "1.x" }
      ]
    },
    "component": {
      "type": "application",
      "name": "case-management-portal",
      "version": "4.2.0",
      "bom-ref": "app-root"
    }
  },
  "components": [
    {
      "type": "library",
      "bom-ref": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1",
      "supplier": { "name": "Apache Software Foundation" },
      "name": "log4j-core",
      "version": "2.17.1",
      "purl": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1",
      "cpe": "cpe:2.3:a:apache:log4j:2.17.1:*:*:*:*:*:*:*",
      "hashes": [ { "alg": "SHA-256", "content": "<sha256-digest>" } ],
      "licenses": [ { "license": { "id": "Apache-2.0" } } ]
    }
  ],
  "dependencies": [
    {
      "ref": "app-root",
      "dependsOn": [ "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1" ]
    }
  ]
}
```

An SPDX 2.3 JSON fragment expressing the same relationship (abridged):

```json
{
  "spdxVersion": "SPDX-2.3",
  "SPDXID": "SPDXRef-DOCUMENT",
  "name": "case-management-portal-4.2.0",
  "dataLicense": "CC0-1.0",
  "creationInfo": {
    "created": "2026-11-15T08:30:00Z",
    "creators": ["Tool: syft-1.x", "Organization: Example Health Platform Team"]
  },
  "packages": [
    {
      "SPDXID": "SPDXRef-log4j-core",
      "name": "log4j-core",
      "versionInfo": "2.17.1",
      "supplier": "Organization: Apache Software Foundation",
      "licenseConcluded": "Apache-2.0",
      "checksums": [ { "algorithm": "SHA256", "checksumValue": "<sha256-digest>" } ],
      "externalRefs": [
        { "referenceCategory": "PACKAGE-MANAGER", "referenceType": "purl",
          "referenceLocator": "pkg:maven/org.apache.logging.log4j/log4j-core@2.17.1" }
      ]
    }
  ],
  "relationships": [
    { "spdxElementId": "SPDXRef-DOCUMENT", "relationshipType": "DESCRIBES",
      "relatedSpdxElement": "SPDXRef-log4j-core" }
  ]
}
```

### The "BOM Family" Beyond Software

| BOM type | Describes | Typical use |
| --- | --- | --- |
| SBOM | Software components | Vulnerability, licence, procurement |
| HBOM | Hardware components | Firmware/hardware provenance, counterfeit risk |
| SaaSBOM / service BOM | Services, endpoints, data flows | Cloud and API dependency visibility |
| AIBOM / ML-BOM | Models, datasets, training pipelines | AI governance (see G7 guidance) |
| CBOM | Cryptographic assets and algorithms | Post-quantum migration planning |
| OBOM | Operational environment (installed packages, hosts) | Runtime inventory |
| VEX | Exploitability status of vulnerabilities | Triage, noise reduction |
| Attestation (CDXA / in-toto) | Claims, evidence, provenance | Assurance and compliance |

### SBOM Generation

#### Approaches

1. **Package-manager and build-tool native:** Maven/Gradle CycloneDX plugins, `cyclonedx-npm`, `cargo-cyclonedx`, `cyclonedx-python`. These tend to be accurate for their ecosystem and build-time context.
2. **Filesystem / image scanners:** Syft, Trivy, cdxgen and similar tools inspect directories, images and archives. They are broad but depend on detection heuristics.
3. **Binary composition analysis:** commercial and open-source tools for firmware and closed-source binaries.
4. **Enterprise compliance platforms:** ORT, ScanCode-based pipelines, Dependency-Track and commercial SCA suites.
5. **Runtime observation:** agent-based or eBPF-based collection of loaded modules.

Behaviour and flags vary by tool version. Verify against current documentation.

**Example**

```bash
# Source/filesystem SBOM in CycloneDX JSON
syft dir:. -o cyclonedx-json=sbom.cdx.json

# Container image SBOM in SPDX JSON
syft registry.example.org/team/portal:4.2.0 -o spdx-json=sbom.spdx.json

# Alternative generators
trivy image --format cyclonedx --output sbom.cdx.json registry.example.org/team/portal:4.2.0
cdxgen -t java -o bom.json .

# Structural validation (CycloneDX CLI)
cyclonedx validate --input-file sbom.cdx.json --input-format json
```

#### Quality Pitfalls

| Problem | Effect | Mitigation |
| --- | --- | --- |
| Missing transitive dependencies | Under-reported exposure | Generate at build time from resolved lockfiles; verify depth |
| Wrong or missing identifiers | Failed vulnerability matching | Emit PURL and CPE; validate against registries |
| Vendored or copied code (no package metadata) | Invisible components | Snippet or fingerprint analysis; require vendoring declarations |
| Statically linked native libraries | Missing from manifests | Binary composition analysis; link-map inspection |
| Container base-image layers | OS packages omitted | Scan the image as well as the application |
| Stale SBOMs | Describe a release that no longer matches reality | Regenerate per build; version SBOMs |
| Tool disagreement | Different component counts for the same artifact | Record generation context and tool; reconcile multiple outputs |

[Inference] Published commentary on the 2026 guidance notes it does not provide a test for missing components, so completeness remains the producer's responsibility and the consumer's risk.

### Vulnerability Management with SBOM and VEX

#### Matching Pipeline

1. Ingest the SBOM and normalise identifiers (PURL/CPE).
2. Match against vulnerability sources (NVD, OSV, GitHub Advisories, EUVD, vendor feeds).
3. Enrich with exploitability data: CISA KEV status, EPSS probability, CVSS severity.
4. Apply VEX statements from the producer.
5. Prioritise using asset criticality and reachability.
6. Remediate, mitigate or accept, and record the decision.

An illustrative prioritisation heuristic [Inference, not a standard]:

$$\text{Priority}(v,c,s)=w_1\cdot\text{EPSS}(v)+w_2\cdot\mathbb{1}[v\in\text{KEV}]+w_3\cdot\text{Reach}(v,c)+w_4\cdot\text{Crit}(s)$$

Here $v$ is a vulnerability, $c$ a component, $s$ a system, $\text{Reach}$ is a 0–1 estimate that the vulnerable code path is reachable, and $\text{Crit}$ is business or mission criticality. The weights $w_i$ are organization-specific.

#### VEX (Vulnerability Exploitability eXchange)

VEX conveys whether a product is actually affected by a given vulnerability. Without it, SBOM consumers face many false positives, because a flaw can exist in a component but be unreachable in the product.

Common status values (names vary slightly by format):

| Status | Meaning |
| --- | --- |
| `not_affected` | Product is not impacted (a justification is expected) |
| `affected` | Product is impacted (an action statement is recommended) |
| `fixed` | Fixed in the identified product version |
| `under_investigation` | Assessment in progress |

Typical justifications for `not_affected`: component not present; vulnerable code not present; vulnerable code not in the execute path; vulnerable code cannot be controlled by an adversary; inline mitigations already exist.

VEX is available as CSAF VEX profile documents, OpenVEX, and CycloneDX VEX.

**Example**

```json
{
  "@context": "https://openvex.dev/ns/v0.2.0",
  "@id": "https://example.org/vex/2026-0142",
  "author": "Example Health Platform Product Security",
  "timestamp": "2026-11-15T09:00:00Z",
  "version": 1,
  "statements": [
    {
      "vulnerability": { "name": "CVE-2021-44228" },
      "products": [ { "@id": "pkg:oci/portal@sha256:<image-digest>" } ],
      "status": "not_affected",
      "justification": "vulnerable_code_not_present",
      "impact_statement": "JndiLookup class removed from the shipped log4j-core artifact."
    }
  ]
}
```

(Field names reflect the OpenVEX specification at the time of writing; verify against the current version.)

```mermaid
flowchart TD
    V["New CVE published"] --> Q1{"Component listed in SBOM?"}
    Q1 -- "No" --> N1["not_affected: component_not_present (verify SBOM completeness)"]
    Q1 -- "Yes" --> Q2{"Vulnerable code present in shipped build?"}
    Q2 -- "No" --> N2["not_affected: vulnerable_code_not_present"]
    Q2 -- "Yes" --> Q3{"Code path reachable and attacker-controllable?"}
    Q3 -- "No" --> N3["not_affected: not_in_execute_path or cannot_be_controlled"]
    Q3 -- "Yes" --> Q4{"Fix available?"}
    Q4 -- "Yes" --> F1["affected: upgrade, then publish status fixed"]
    Q4 -- "No" --> F2["affected: apply mitigation, publish action statement"]
```

### Integrity, Provenance and Attestation

An SBOM lists what is inside. Provenance states how and by whom an artifact was produced. Together they support verification across tiers.

#### Key Frameworks and Tools

| Framework | Role |
| --- | --- |
| **SLSA** (Supply-chain Levels for Software Artifacts) | Graduated requirements for build provenance. Version 1.2 introduced a Source Track alongside the Build Track. |
| **in-toto** | Attestation framework: signed statements about supply chain steps (predicates such as provenance, SBOM, vulnerability scan). |
| **Sigstore** (cosign, Fulcio, Rekor) | Keyless or key-based signing, short-lived certificates and a transparency log. |
| **NIST SSDF (SP 800-218)** | Secure software development practice catalogue. |
| **NIST SP 800-161 Rev. 1** | Cybersecurity supply chain risk management (C-SCRM) for organizations. |
| **OpenSSF Scorecard** | Automated project-health checks for open-source dependencies. |
| **OWASP SCVS** | Software Component Verification Standard (verification requirements). |
| **ISO/IEC 5230 (OpenChain)** and **ISO/IEC 18974** | Open-source licence compliance and security assurance programme standards. |
| **ISO/IEC 27036** | Information security for supplier relationships. [stella-ops](https://git.stella-ops.org/stella-ops.org/git.stella-ops.org/src/commit/25254e3831dbc3e9625f23a0ba43296101b4a821/docs/product-advisories/27-Nov-2025%20-%20Blueprint%20for%20a%202026%E2%80%91Ready%20Scanner.md) |

#### SLSA Build Track Levels (v1.x)

| Level | Requirement summary |
| --- | --- |
| Build L1 | Provenance exists and describes how the artifact was built |
| Build L2 | Build runs on a hosted platform that generates and signs provenance |
| Build L3 | Hardened build platform; isolation between builds; provenance resistant to forgery by build tenants |

**Example**

```bash
# Attach the SBOM to an image as a signed in-toto attestation (keyless, OIDC-based)
cosign attest --yes --type cyclonedx --predicate sbom.cdx.json \
  registry.example.org/team/portal@sha256:<image-digest>

# Consumer verifies origin and fetches the SBOM
cosign verify-attestation --type cyclonedx \
  --certificate-identity "https://github.com/example-org/portal/.github/workflows/release.yml@refs/tags/v4.2.0" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
  registry.example.org/team/portal@sha256:<image-digest>
```

Flags, output formats and defaults have changed across cosign major versions. Confirm against the installed version's documentation.

**Key Points**

- Always reference artifacts by immutable digest, not mutable tags, when binding an SBOM or attestation.
- The 2026 CISA "SBOM Author Signature" element means an SBOM that is signed and verifiable is becoming a baseline expectation rather than an optional extra.
- Signing proves origin and integrity of the statement. It does not prove the SBOM is complete or correct.

### End-to-End Architecture

```mermaid
flowchart LR
    subgraph Producer["Producer tier (Tier 1 and below)"]
        A["Source repository"] --> B["Hardened CI build"]
        B --> C["SBOM generation (build context)"]
        C --> D["Sign: SBOM, provenance, VEX"]
        D --> E["Registry and SBOM repository"]
    end
    subgraph Consumer["Acquirer tier (Tier 0)"]
        F["Ingestion and signature verification"] --> G["Component inventory (portfolio graph)"]
        G --> H["Vulnerability matching + VEX"]
        H --> I["Policy gate and risk register"]
        I --> J["Patch, mitigate or accept"]
    end
    E --> F
    J -. "questions about redacted or unknown data" .-> A
```

#### Reference Pipeline Steps

1. **Pin and resolve:** commit lockfiles; use an internal proxy registry with allow-listing.
2. **Build hermetically:** ephemeral, isolated runners; no ambient network beyond the proxy.
3. **Generate SBOM at build time:** record generation context, tool name and version.
4. **Sign:** attach SBOM, provenance and VEX as attestations bound to the artifact digest.
5. **Publish:** push artifact and attestations to the registry; update the SBOM repository.
6. **Gate at admission:** consumers verify signatures and policy before deployment.
7. **Monitor continuously:** re-evaluate stored SBOMs whenever new vulnerability data arrives.
8. **Close the loop:** feed findings back to producers; track remediation timelines.

**Example**

```bash
# Upload an SBOM to an SBOM-analysis platform such as OWASP Dependency-Track
curl -sS -X POST "https://dtrack.example.org/api/v1/bom" \
  -H "X-Api-Key: ${DT_API_KEY}" \
  -F "projectName=case-management-portal" \
  -F "projectVersion=4.2.0" \
  -F "autoCreate=true" \
  -F "bom=@sbom.cdx.json"

# Scan an SBOM directly with an open-source matcher
grype sbom:./sbom.cdx.json --fail-on high
```

#### Exchange Across Multiple Tiers

In a tiered chain, each tier can only fully describe its own contribution. Common patterns:

| Pattern | Description | Trade-off |
| --- | --- | --- |
| **Flattened SBOM** | Producer merges all tiers into one document | Simple for consumers; producer must have visibility; large documents |
| **Nested / hierarchical SBOM** | Parent SBOM references component SBOMs (CycloneDX BOM-Link / external references, SPDX external document references) | Scales; each supplier maintains their own; consumers must resolve links reliably |
| **Repository / pull model** | SBOMs stored in a repository queried by consumers | Always current; requires access control and availability |
| **Push with release** | SBOM shipped alongside each release | Offline-friendly; may go stale between releases |
| **Standardised discovery API** | Machine-readable discovery of SBOMs, VEX and attestations for a product (the Transparency Exchange API effort within Ecma TC54 targets this) | Reduces bespoke integration; maturity should be verified |

The 2026 CISA coverage guidance allows linked SBOMs for subcomponents as long as the recipient can access all linked documents. Contractual provisions should therefore guarantee access to nested SBOMs, not merely to the top-level document.

### Regulation and Policy

#### United States

- **EO 14028 (2021)** launched federal SBOM and secure-development policy. NTIA's 2021 minimum elements (seven data fields) became widely used.
- **Attestation memoranda rescinded.** On January 23, 2026, OMB issued M-26-05, rescinding M-22-18 and M-23-16, which had required agencies to collect the Secure Software Development Attestation ("Common Form"). The Common Form is now optional. An agency may adopt contractual terms requiring a software provider to supply a current SBOM upon request. For cloud service providers, agencies are directed toward specifying delivery of an SBOM of the runtime production environment on request. [- within Law Department Performance and Coronavirus (COVID-19) topic(s) +3](https://www.mondaq.com/unitedstates/security/1739806/software-de-simplified-trump-administration-rescinds-standardized-secure-software-development-attestation-requirements)
- **Consequence:** SBOM obligations for federal suppliers now depend heavily on the individual agency's policy and contract language. Fragmentation is a recognised risk.
- **CISA 2026 Minimum Elements** (above) are the current reference baseline for content.
- **FDA** requires SBOMs for "cyber devices" under Section 524B of the FD&C Act. Interaction with the 2026 baseline is not yet settled [Unverified].

#### European Union

- **Cyber Resilience Act (Regulation (EU) 2024/2847).** It entered into force on December 10, 2024 and becomes fully applicable on December 11, 2027. [techtarget](https://www.techtarget.com/cybersecurity/feature/EU-Cyber-Resilience-Act-reporting-What-CISOs-need-to-know?amp=1)
- **Reporting from September 11, 2026.** Manufacturers must comply with Article 14 reporting obligations from this date, even though general product requirements do not yet apply. Actively exploited vulnerabilities must be reported within 24 hours and severe incidents within 72 hours via a centralized platform managed by ENISA. [Inference] The 24-hour and 72-hour figures describe the initial notification stage, and later updates and final reports follow, so confirm stage-by-stage deadlines in the regulation text. [natlawreview](https://natlawreview.com/article/cyber-resilience-act-11-september-2026-key-starting-point-reporting-obligations)[sam-solutions](https://sam-solutions.com/?p=33576)
- **SBOM duty.** Annex I requires manufacturers to identify and document components, including drawing up an SBOM in a commonly used, machine-readable format covering at least top-level dependencies. This is part of technical documentation provided to market surveillance authorities on request rather than necessarily published to customers.
- **Penalties.** Up to EUR 15 million or 2.5% of worldwide turnover for core non-compliance. [orbiqhq](https://www.orbiqhq.com/eu-regulations/cyber-resilience-act/og)
- Other relevant EU and national instruments include NIS2 (organizational security), DORA (ICT third-party risk for financial entities), and Germany's BSI TR-03183 (SBOM technical guideline).

#### Other Jurisdictions

[Inference] Japan (METI guidance, with its agencies co-authoring the 2026 CISA publication), the UK, Canada, Australia and others publish software supply chain guidance with SBOM provisions. Programme details differ, so verify the current national position before drafting contracts.

#### Regulatory Comparison

| Instrument | Binding? | SBOM role | Key dates |
| --- | --- | --- | --- |
| CISA 2026 Minimum Elements | Guidance (referenced by agencies and contracts) | Defines baseline content | Published July 29, 2026 |
| OMB M-26-05 | Binding on US federal agencies | SBOM optional, by contract and risk | Issued January 23, 2026 |
| EU CRA | Binding regulation | SBOM in technical documentation; vulnerability reporting | Reporting from September 11, 2026; full from December 11, 2027 |
| FDA §524B | Binding for cyber devices | SBOM in premarket submissions | In effect |

### Applications in Services, Public-Sector and Humanitarian Contexts

#### Managed and Digital Services

- MSPs and SaaS providers form a **concentrated Tier-1 layer**. One compromise (as with remote-management software) cascades to many Tier-0 customers.
- For services, the deliverable is often a **runtime SBOM or SaaSBOM** describing the production environment and external service dependencies, rather than a downloadable artifact. The US guidance on runtime production environment SBOMs for cloud providers reflects this.
- Service contracts should address change notification, because a service's component set changes without customer-initiated upgrades.

#### Public-Sector Procurement

Public bodies buy large portfolios, often with long lifecycles, limited in-house engineering and heavy reliance on integrators.

| Procurement stage | SBOM-related action |
| --- | --- |
| Requirements | Specify SBOM format(s), minimum elements, update frequency, signature expectations |
| Evaluation | Score supplier transparency, vulnerability-handling process, VEX capability |
| Contract | Obligations for SBOM delivery per release, notification of critical vulnerabilities, access to nested SBOMs, redaction-query process |
| Operation | Ingest into a portfolio repository; continuous matching; patch SLAs |
| Exit / renewal | End-of-support tracking; evidence of remediation history |

**Example**

Illustrative contract language (adapt with legal counsel):

> The Supplier shall deliver, with each release and within [X] days of any material change, a machine-readable SBOM in SPDX or CycloneDX format that meets the then-current CISA Minimum Elements for a Software Bill of Materials, including transitive dependencies, signed by the Supplier, together with VEX statements for vulnerabilities listed in CISA's Known Exploited Vulnerabilities catalog affecting delivered components. Where information is withheld, the Supplier shall identify the withheld fields and provide a documented process for the Customer to request clarification.

#### Humanitarian and Non-Profit Settings

Humanitarian organizations face a distinct profile:

- **Heavy open-source and donated-software dependence** (data collection, case management, logistics, registration and cash-transfer platforms), often maintained by small teams or community volunteers.
- **Sensitive beneficiary data** (displacement, health, protection cases). A compromise can endanger affected people. The reported 2022 compromise of an ICRC-contracted system holding data on more than 500,000 people, which reportedly exploited an unpatched vulnerability, illustrates the stakes.
- **Constrained connectivity and devices**, which complicate rapid patching and SBOM synchronization. Offline-friendly pushed SBOMs and periodic batch matching are often more realistic than continuous cloud polling.
- **Federated, multi-tier delivery** through donors, implementing partners and field offices, each controlling different parts of the stack.
- **Limited security staffing**, so automation, shared services and consortium approaches are valuable.

Practical measures:

1. Maintain a **portfolio-level inventory** (SBOM repository) for the organization's top systems, starting with those holding personal data.
2. Request SBOMs and VEX from implementing partners and platform vendors through grant and subcontract clauses.
3. Prefer components with **active maintenance, signed releases and published advisories**. Use OpenSSF Scorecard as a screening input.
4. Pool resources: shared SBOM tooling and vulnerability triage across a consortium or cluster.
5. Define **degraded-mode procedures** for field sites that cannot patch immediately (network segmentation, compensating controls recorded in VEX or risk registers).
6. Treat donated or legacy systems as first-class inventory items, including end-of-life tracking.

### Metrics and Maturity

| Metric | Definition | Typical use |
| --- | --- | --- |
| SBOM coverage | Share of in-scope products with a current SBOM | Programme reach |
| Freshness | Age of SBOM relative to the latest release | Staleness risk |
| Completeness | $\text{Coverage}$ ratio (see exposure mathematics) | Quality |
| Identifier match rate | Components with valid PURL/CPE that resolve in databases | Matching effectiveness |
| Signed share | Share of SBOMs with verified signatures | Trust |
| Time to identify (TTI) | Time from advisory to confirmed exposure list | Response speed |
| Time to remediate (TTR) | Time from confirmation to fix deployed | Operational performance |
| VEX ratio | Fraction of raw findings resolved by VEX as `not_affected` | Noise reduction |

$$\text{TTR}=t_{\text{fix deployed}}-t_{\text{exposure confirmed}}$$

A simple maturity ladder [Inference]:

| Level | Description |
| --- | --- |
| 0 | No inventory; component questions answered manually |
| 1 | SBOMs generated for some products, ad hoc |
| 2 | SBOM at build time for all in-scope products; stored centrally |
| 3 | Signed SBOMs, continuous matching, VEX consumed and produced |
| 4 | Supplier SBOM requirements enforced contractually; admission policy gates; transitive supplier visibility |

### Limitations and Common Misconceptions

- **An SBOM is not a security guarantee.** It supports decisions but does not remove flaws.
- **Completeness is unverifiable by the consumer.** An omitted component is invisible. Published analyses note the guidance lacks a test for missing components.
- **Signed does not mean correct.** A signature proves origin and integrity, not accuracy.
- **Presence is not exploitability.** Without VEX or reachability analysis, many alerts are false positives.
- **Matching depends on identifiers.** Missing or inconsistent PURL/CPE degrades results. Vulnerability databases themselves have latency and quality gaps.
- **Sensitive disclosure.** Detailed SBOMs can inform attackers. Distribution and delivery controls matter.
- **AI-assisted development** can introduce components or snippets not captured by manifests. [Inference] This makes build-time and snippet-level analysis more important.
- **Beyond components.** SBOMs do not cover build-system integrity, maintainer risk, or configuration. Provenance, Scorecards and secure development practices address these.
- **Format conversion loss.** Converting between SPDX and CycloneDX can drop fields. Retain the original.

### Implementation Roadmap

1. **Scope and inventory.** List products, services and platforms in scope. Rank by data sensitivity and mission criticality.
2. **Choose formats and a profile.** Adopt CycloneDX and/or SPDX, aligned to the CISA 2026 elements and any CRA or contractual needs.
3. **Instrument builds.** Generate SBOMs at build time, record generation context and tool, regenerate per release.
4. **Add identity and signing.** Establish signing identities and attach SBOMs as attestations bound to digests.
5. **Stand up a repository and matcher.** Central SBOM store with continuous vulnerability matching and EUVD/OSV/NVD/KEV/EPSS enrichment.
6. **Introduce VEX.** Produce VEX for shipped products. Consume supplier VEX.
7. **Set supplier requirements.** Insert clauses in contracts, grants and subcontracts covering transitive visibility, nested SBOM access, redaction processes and notification timelines.
8. **Gate and monitor.** Enforce admission policies. Track the metrics above.
9. **Prepare for regulation.** Map to CRA Article 14 reporting workflows and Annex I documentation if products reach EU markets.
10. **Exercise.** Run a Log4Shell-style drill: given a hypothetical critical CVE, measure time to a verified exposure list.

**Example**

A condensed GitHub Actions job producing and attesting an SBOM (action versions are illustrative and should be pinned to reviewed commit digests):

```yaml
name: release-sbom
on:
  push:
    tags: ["v*"]
permissions:
  contents: read
  id-token: write
  attestations: write
  packages: write
jobs:
  sbom:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@<commit-sha>
      - name: Generate SBOM
        run: |
          curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh | sh -s -- -b /usr/local/bin
          syft dir:. -o cyclonedx-json=sbom.cdx.json
      - name: Attest SBOM
        uses: actions/attest-sbom@<commit-sha>
        with:
          subject-name: ghcr.io/example-org/portal
          subject-digest: sha256:<image-digest>
          sbom-path: sbom.cdx.json
```

**Output**

A successful run yields a signed attestation recorded in a transparency log and a CycloneDX document containing component, hash, licence and relationship data that downstream consumers can verify and ingest.

### Conclusion

Software supply chains are tiered, dynamic and deeply shared. The risk a Tier-0 organization carries is largely determined by tiers it never contracts with. SBOMs make that structure visible by providing a machine-readable, transitive inventory. VEX makes the inventory actionable by separating present-but-harmless components from genuinely exploitable ones. Provenance and signatures add integrity.

The 2026 regulatory and guidance landscape raises expectations. The CISA 2026 Minimum Elements require authenticated, tool-traceable, transitive and licence-aware SBOMs. The EU CRA is turning vulnerability reporting and component documentation into legal obligations. US federal attestation mandates have been replaced by agency-specific, risk-based, contract-driven requirements. For public-sector, service and humanitarian organizations, where data sensitivity is high and security capacity is often limited, the practical path is automation-first: generate at build time, sign, store centrally, match continuously, and write transparency obligations into every supplier agreement.

### Related Topics

- Multi-tier supplier visibility, concentration risk and fourth-party risk management
- SPDX 3.0 profile model and CycloneDX 1.7 attestations (CDXA) in depth
- VEX authoring workflows with CSAF and OpenVEX
- SLSA Build and Source tracks, reproducible builds and hermetic CI design
- Sigstore internals (Fulcio, Rekor, trusted publishing) and key management
- Transparency Exchange API (TEA) and SBOM discovery and distribution
- AI SBOM and ML-BOM (G7 minimum elements), dataset and model provenance
- Hardware and firmware BOMs and counterfeit-component controls
- Cryptography BOM (CBOM) and post-quantum migration inventory
- EU CRA conformity assessment, Annex I technical documentation and Article 14 reporting playbooks
- Cloud and SaaS runtime SBOM and SaaSBOM practice
- Open-source maintainer sustainability, project-health metrics and funding models
- Software supply chain risk in digital public goods and humanitarian platforms
- Procurement clause libraries and supplier assessment questionnaires