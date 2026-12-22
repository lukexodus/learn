## Software Bill of Materials Generation


A **Software Bill of Materials (SBOM)** is a formal, machine-readable inventory of the components that make up a software artifact: libraries, packages, their versions, suppliers, licenses, cryptographic hashes, and the relationships between them. SBOM generation is the process of producing that inventory automatically from source trees, lockfiles, build outputs, container images, or installed systems.

In robotics and automation, SBOMs matter because a single robot image can combine an RTOS or Linux distribution, ROS 2 packages, vendor SDKs, Python wheels, C++ libraries, firmware blobs, and container layers. When a vulnerability is disclosed in a library such as OpenSSL or `libwebp`, operators must be able to answer "which robots in the fleet contain this component, at which version?" within hours. Regulatory and procurement pressure (for example US Executive Order 14028 guidance, the EU Cyber Resilience Act, and IEC 62443-oriented industrial requirements) also increasingly asks for SBOMs as deliverables. Specific legal obligations vary by jurisdiction and change over time, so verify current requirements for your market.

Tool names, flags, and format versions evolve quickly. Verify specifics against current documentation for the versions you install.

### SBOM Fundamentals

**Key Points**

- **Component**: a unit of software (library, application, container image, OS package, firmware, file).
- **Identifier**: a stable way to name a component, most commonly a **Package URL (purl)** or a **CPE**. Identifiers enable matching against vulnerability databases.
- **Relationship**: how components connect (`DEPENDS_ON`, `CONTAINS`, `BUILD_DEPENDENCY_OF`, and so on).
- **Provenance**: where and how the SBOM and the artifact were produced (tool, version, build environment, timestamp).
- **Depth**: direct dependencies only, or the full transitive graph. Transitive coverage is generally needed for vulnerability response.
- **Hash**: content digest (for example SHA-256) that binds a component entry to specific bytes.

#### NTIA Minimum Elements

The NTIA "Minimum Elements for an SBOM" (2021) defines baseline data fields:

| Element | Description |
| --- | --- |
| Supplier Name | Entity that creates or distributes the component |
| Component Name | Name of the component |
| Version of the Component | Version identifier |
| Other Unique Identifiers | purl, CPE, SWID, or similar |
| Dependency Relationship | How components relate |
| Author of SBOM Data | Entity that created the SBOM |
| Timestamp | Time of SBOM assembly |

Later guidance (for example CISA's updates) proposes additional fields such as hashes, license, tool name, and generation context [verify current status of these updates].

### SBOM Formats

Two formats dominate; a third is used mainly for software identification.

| Format | Steward | Serializations | Strengths |
| --- | --- | --- | --- |
| **SPDX** | Linux Foundation | JSON, YAML, RDF, tag-value, XLSX | License compliance, ISO/IEC 5962:2021 standard, rich file-level detail |
| **CycloneDX** | OWASP | JSON, XML, protobuf | Security focus, VEX support, services and ML components, lightweight |
| **SWID tags** | ISO/IEC 19770-2 | XML | Installed-software identification; less common for SBOM exchange |

#### CycloneDX Example (JSON, abbreviated)

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "serialNumber": "urn:uuid:3e671687-395b-41f5-a30f-a58921a69b79",
  "version": 1,
  "metadata": {
    "timestamp": "2026-09-30T09:00:00Z",
    "tools": [{ "vendor": "anchore", "name": "syft", "version": "1.x" }],
    "component": {
      "type": "application",
      "name": "robot-controller",
      "version": "1.4.2"
    }
  },
  "components": [
    {
      "type": "library",
      "name": "numpy",
      "version": "1.26.4",
      "purl": "pkg:pypi/numpy@1.26.4",
      "hashes": [{ "alg": "SHA-256", "content": "<digest>" }],
      "licenses": [{ "license": { "id": "BSD-3-Clause" } }]
    },
    {
      "type": "library",
      "name": "libboost-system1.74.0",
      "version": "1.74.0-14ubuntu3",
      "purl": "pkg:deb/ubuntu/libboost-system1.74.0@1.74.0-14ubuntu3?arch=amd64&distro=ubuntu-22.04"
    }
  ],
  "dependencies": [
    { "ref": "pkg:pypi/numpy@1.26.4", "dependsOn": [] }
  ]
}
```

#### SPDX Example (JSON, abbreviated)

```json
{
  "spdxVersion": "SPDX-2.3",
  "dataLicense": "CC0-1.0",
  "SPDXID": "SPDXRef-DOCUMENT",
  "name": "robot-controller-1.4.2",
  "documentNamespace": "https://example.org/spdx/robot-controller-1.4.2-<uuid>",
  "creationInfo": {
    "created": "2026-09-30T09:00:00Z",
    "creators": ["Tool: syft-1.x", "Organization: Example Robotics"]
  },
  "packages": [
    {
      "SPDXID": "SPDXRef-Package-numpy",
      "name": "numpy",
      "versionInfo": "1.26.4",
      "downloadLocation": "NOASSERTION",
      "licenseConcluded": "BSD-3-Clause",
      "externalRefs": [
        {
          "referenceCategory": "PACKAGE-MANAGER",
          "referenceType": "purl",
          "referenceLocator": "pkg:pypi/numpy@1.26.4"
        }
      ]
    }
  ],
  "relationships": [
    {
      "spdxElementId": "SPDXRef-DOCUMENT",
      "relationshipType": "DESCRIBES",
      "relatedSpdxElement": "SPDXRef-Package-numpy"
    }
  ]
}
```

`NOASSERTION` is the SPDX value for "information not determined"; it is preferable to fabricating data.

### Identifiers

#### Package URL (purl)

```text
pkg:<type>/<namespace>/<name>@<version>?<qualifiers>#<subpath>
```

| Ecosystem | Example purl |
| --- | --- |
| PyPI | `pkg:pypi/pyserial@3.5` |
| npm | `pkg:npm/%40angular/core@17.0.0` |
| Maven | `pkg:maven/org.apache.commons/commons-lang3@3.14.0` |
| Debian | `pkg:deb/debian/libssl3@3.0.11-1?arch=amd64` |
| Cargo | `pkg:cargo/serde@1.0.195` |
| Conan (C++) | `pkg:conan/boost@1.83.0` |
| Generic | `pkg:generic/vendor-sdk@2.1.0` |
| Container | `pkg:oci/ubuntu@sha256%3A<digest>?repository_url=docker.io/library/ubuntu` |

purl is ecosystem-native, which makes it the preferred join key for vulnerability matching via OSV and similar sources.

#### CPE

CPE (Common Platform Enumeration) strings such as `cpe:2.3:a:openssl:openssl:3.0.11:*:*:*:*:*:*:*` are used by the NVD. CPE matching is fuzzy and prone to false positives and negatives, so tools often emit both purl and CPE candidates.

### Generation Approaches

SBOM data can be collected at different stages, each with different fidelity.

```mermaid
flowchart LR
    A[Source Code<br/>and Lockfiles] -->|Source analysis| S1[Source SBOM]
    B[Build Process<br/>compilers, package managers] -->|Build-time capture| S2[Build SBOM]
    C[Built Artifact<br/>binary, wheel, deb] -->|Artifact analysis| S3[Analyzed SBOM]
    D[Container Image<br/>or Root Filesystem] -->|Image scanning| S4[Image SBOM]
    E[Deployed System<br/>running device] -->|Runtime inventory| S5[Runtime SBOM]
    S1 --> M[Merge, Dedupe,<br/>Enrich]
    S2 --> M
    S3 --> M
    S4 --> M
    S5 --> M
    M --> F[Signed Release SBOM<br/>+ Attestation]
```

CISA's SBOM type taxonomy names these stages: **Design, Source, Build, Analyzed, Deployed, Runtime**.

| Approach | Input | Advantages | Limitations |
| --- | --- | --- | --- |
| Source / manifest analysis | `package.xml`, `requirements.txt`, `poetry.lock`, `Cargo.lock`, `conanfile.txt`, `package-lock.json` | Fast, precise for declared deps | Misses vendored or statically linked code, system libs |
| Build-time instrumentation | Build system hooks (CMake, Bazel, Yocto, Maven/Gradle plugins) | Highest accuracy: records what was actually compiled and linked | Requires build-system integration |
| Artifact / binary analysis | Compiled binaries, wheels, `.deb` files | Works without source access | Heuristic; version detection may be unreliable |
| Image / filesystem scan | Container images, rootfs, OS package databases (`dpkg`, `rpm`) | Captures OS layer completely | Cannot see components outside package managers |
| Runtime / device inventory | Live devices | Reflects reality after field updates | Requires agent or update-framework integration |

**Key Points**

- Build-time generation is the most accurate for compiled languages (C/C++, Rust) where lockfiles may not exist or fully describe the linked result.
- Scanners that read package-manager databases (`/var/lib/dpkg/status`, `rpmdb`) give reliable OS-layer inventories.
- No single technique is complete; combine methods and reconcile results.

### Tooling Landscape

| Tool | Focus | Output formats |
| --- | --- | --- |
| **Syft** (Anchore) | Container images, directories, archives, many ecosystems | SPDX, CycloneDX, Syft JSON |
| **Trivy** (Aqua) | Images, filesystems, repos; also vulnerability scanning | SPDX, CycloneDX |
| **cdxgen** (CycloneDX) | Source projects, many languages, build-aware | CycloneDX |
| **CycloneDX language plugins** | `cyclonedx-py`, `cyclonedx-npm`, `cyclonedx-gomod`, `cyclonedx-cargo`, Maven/Gradle plugins | CycloneDX |
| **spdx-sbom-generator / SPDX tools** | Language-manifest based SPDX generation | SPDX |
| **ScanCode Toolkit** | License and copyright detection at file level | SPDX, CycloneDX, custom JSON |
| **ORT (OSS Review Toolkit)** | Analyzer, scanner, evaluator, reporter pipeline; strong for compliance | SPDX, CycloneDX |
| **Yocto `create-spdx` class** | Embedded Linux build-time SPDX | SPDX |
| **Bazel rules / `rules_sbom`** | Hermetic build graph SBOMs | SPDX (varies) |
| **sbom-tool** (Microsoft) | Build-integrated SBOM generation | SPDX |
| **Dependency-Track** | SBOM ingestion, continuous vulnerability analysis (consumer, not generator) | Consumes CycloneDX |
| **Grype**, **OSV-Scanner** | Vulnerability matching against an SBOM or target | N/A (consumers) |

Project maintenance status and feature sets change; confirm current activity and supported formats before standardizing on a tool.

### Generating SBOMs: Practical Examples

#### Python Projects

```bash
python -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
pip install cyclonedx-bom

# Environment-based SBOM (captures what is installed)
cyclonedx-py environment --output-format JSON -o sbom-python.cdx.json

# Requirements-file-based SBOM
cyclonedx-py requirements requirements.txt --output-format JSON -o sbom-req.cdx.json
```

Subcommand names and options differ between `cyclonedx-bom` major versions; check `cyclonedx-py --help`.

Pinned, hash-locked requirements (for example from `pip-compile --generate-hashes`) produce more reproducible SBOMs than unpinned ranges.

#### C++ Projects with Conan

```bash
conan install . --output-folder=build
pip install cyclonedx-conan     # [Unverified: package availability and maintenance vary]
# Alternative: use Conan's built-in `conan graph info --format=json` and convert to CycloneDX
conan graph info . --format=json > graph.json
```

C++ projects without a package manager (vendored sources, git submodules, CMake `FetchContent`) require explicit handling: list components manually in a supplemental file, or use ScanCode/ORT to detect vendored code.

#### CMake Build-Time Metadata Sketch

A practical pattern for compiled projects is to record dependency metadata during configuration:

```cmake
find_package(Boost 1.74 REQUIRED COMPONENTS system)

# Emit a component manifest that an SBOM merge step consumes
file(WRITE ${CMAKE_BINARY_DIR}/sbom-components.json
"{\"components\":[
  {\"name\":\"boost\",\"version\":\"${Boost_VERSION_STRING}\",
   \"purl\":\"pkg:generic/boost@${Boost_VERSION_STRING}\"}
]}")
```

A downstream script converts this manifest to CycloneDX or SPDX. This is an illustrative pattern rather than a standard tool.

#### ROS 2 Workspaces

ROS packages declare dependencies in `package.xml`, which can be resolved into a concrete set of system and ROS packages.

```bash
# Resolve all dependency keys to actual packages
rosdep install --simulate --from-paths src --ignore-src -y > resolved-deps.txt

# Inventory installed ROS and OS packages on a build machine or image
dpkg-query -W -f='${Package} ${Version} ${Architecture}\n' > installed-packages.txt
syft dir:/opt/ros/humble -o cyclonedx-json > sbom-ros.cdx.json
```

Combine three sources for a complete ROS deployment SBOM:

1. `package.xml` files (declared ROS package graph).
2. The OS package database (system libraries, `/opt/ros/<distro>` packages installed via `apt`).
3. The Python environment (wheels installed via `pip`).

#### Container Images

```bash
# Generate from an image
syft packages docker:myorg/robot-controller:1.4.2 -o spdx-json=sbom.spdx.json
syft packages docker:myorg/robot-controller:1.4.2 -o cyclonedx-json=sbom.cdx.json

# Alternative with Trivy
trivy image --format cyclonedx --output sbom.cdx.json myorg/robot-controller:1.4.2

# Docker BuildKit can attach an SBOM attestation at build time
docker buildx build --sbom=true --provenance=true -t myorg/robot-controller:1.4.2 .
```

For multi-stage builds, scan the **final** image; build-stage dependencies that do not ship are not part of the deliverable's SBOM (but may belong in a separate build-environment SBOM).

#### Embedded Linux with Yocto

```bitbake
# conf/local.conf
INHERIT += "create-spdx"
SPDX_PRETTY = "1"
```

The `create-spdx` class produces SPDX documents per recipe and an image-level SBOM in the deploy directory. Options and class names differ between Yocto releases (for example newer releases changed default SPDX versions and added `SPDX_INCLUDE_SOURCES`); verify with your release's documentation.

#### Firmware and Binary Blobs

Vendor firmware and prebuilt binaries usually lack manifests. Options:

- Request an SBOM from the supplier (increasingly a contractual requirement).
- Use binary analysis tools (for example `binwalk` for extraction, plus string- and signature-based identification) to infer components. Results are heuristic [Inference], so mark such entries with lower confidence.
- Record the blob as an opaque component with name, version, supplier, and hash, and flag its contents as unknown.

### Handling Complexity

#### Transitive Dependencies and Graph Fidelity

Prefer SBOM outputs that include the `dependencies` (CycloneDX) or `relationships` (SPDX) graph. A flat list loses the ability to trace *why* a vulnerable component is present.

#### Static Linking and Vendoring

Statically linked libraries do not appear in the shared-library list or the package manager database. Approaches:

- Record vendored sources explicitly (submodule commit hashes, `FetchContent` tags).
- Use build systems that export dependency graphs (Bazel `query`, CMake `--graphviz`).
- Cross-check with binary scans for known library signatures.

#### Multiple Artifacts and Composition

A robot release typically contains several artifacts. Model this hierarchically: a top-level system SBOM referencing sub-SBOMs for each container, package, and firmware image.

```mermaid
flowchart TD
    R[Robot Release 2026.09<br/>Top-level SBOM] --> A[OS Image SBOM<br/>Ubuntu + kernel]
    R --> B[ROS 2 Overlay SBOM<br/>deb packages]
    R --> C[Application Container SBOM<br/>Python wheels + C++]
    R --> D[Vendor Firmware SBOM<br/>supplier-provided]
    R --> E[Configuration Bundle<br/>calibration + maps]
```

CycloneDX supports referencing external BOMs (`externalReferences` of type `bom`) and BOM-Link URNs; SPDX supports `externalDocumentRefs` for the same purpose.

#### Reproducibility and Determinism

- Sort components and normalize timestamps where the tool allows, so that the same inputs yield byte-identical SBOMs [behavior varies by tool].
- Pin tool versions in CI.
- Use a deterministic `serialNumber` or namespace scheme when uniqueness across regenerations is not desired; otherwise embed a UUID per generation.

#### Licenses

SBOMs can carry SPDX license expressions (for example `Apache-2.0 OR MIT`, `GPL-2.0-only WITH Classpath-exception-2.0`). Distinguish **declared** licenses (from package metadata) from **concluded** licenses (after analysis). Automated detection is imperfect; legal review is required for compliance decisions. This content is technical background and not legal advice.

### CI/CD Integration

A pipeline should generate, validate, sign, publish, and monitor an SBOM for each release artifact.

```mermaid
flowchart LR
    A[Commit / Tag] --> B[Build Artifact]
    B --> C[Generate SBOM<br/>Syft / cdxgen / build plugin]
    C --> D[Validate Schema<br/>and NTIA fields]
    D --> E[Sign and Attest<br/>cosign / in-toto]
    E --> F[Publish with Release<br/>registry + artifact store]
    F --> G[Ingest into<br/>Dependency-Track]
    G --> H[Continuous Vulnerability<br/>Matching and Alerts]
```

#### GitHub Actions Example

```yaml
name: sbom
on:
  push:
    tags: ['v*']

jobs:
  sbom:
    runs-on: ubuntu-22.04
    permissions:
      contents: write
      id-token: write        # for keyless signing
    steps:
      - uses: actions/checkout@v4

      - name: Build image
        run: docker build -t robot-controller:${{ github.ref_name }} .

      - name: Install Syft
        run: |
          curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
| sh -s -- -b /usr/local/bin

      - name: Generate SBOMs
        run: |
          syft packages docker:robot-controller:${{ github.ref_name }} \
            -o cyclonedx-json=sbom.cdx.json \
            -o spdx-json=sbom.spdx.json

      - name: Validate CycloneDX
        run: |
          pip install cyclonedx-python-lib
          python -c "import json; d=json.load(open('sbom.cdx.json')); \
            assert d['bomFormat']=='CycloneDX' and d['components']"

      - name: Sign SBOM (keyless)
        run: |
          cosign sign-blob --yes sbom.cdx.json \
            --output-signature sbom.cdx.json.sig \
            --output-certificate sbom.cdx.json.pem

      - uses: actions/upload-artifact@v4
        with:
          name: sbom
          path: |
            sbom.cdx.json
            sbom.spdx.json
            sbom.cdx.json.sig
            sbom.cdx.json.pem
```

Installing tools by piping a script from the network is convenient but reduces supply-chain assurance; pin versions and verify checksums or use vendor-published actions in security-sensitive pipelines. Action versions, runner images, and tool installation methods change over time.

### Signing, Attestation, and Distribution

An unsigned SBOM can be altered; signing binds it to a publisher and artifact.

```bash
# Attach an SBOM as an OCI attestation to a container image
cosign attest --predicate sbom.cdx.json --type cyclonedx \
  registry.example.org/robot-controller:1.4.2

# Verify the attestation
cosign verify-attestation --type cyclonedx \
  --certificate-identity-regexp '.*' --certificate-oidc-issuer-regexp '.*' \
  registry.example.org/robot-controller:1.4.2
```

The wildcard identity flags above are for illustration only; production verification should constrain the expected signer identity and issuer.

**Key Points**

- Use the **in-toto attestation** format with a CycloneDX or SPDX predicate to bind an SBOM to an artifact digest.
- **SLSA** provenance attestations complement SBOMs: the SBOM answers "what is inside," while provenance answers "how and where it was built."
- Distribute SBOMs alongside the artifact (OCI referrers, release assets, a device-local file such as `/usr/share/sbom/`), so operators can retrieve them without contacting the vendor.

### Consuming SBOMs: Vulnerability Management

```bash
# Match an SBOM against vulnerability databases
grype sbom:./sbom.cdx.json
osv-scanner --sbom=sbom.cdx.json

# Fail a pipeline on high severity findings
grype sbom:./sbom.cdx.json --fail-on high
```

#### VEX (Vulnerability Exploitability eXchange)

An SBOM lists what is present; many reported CVEs are not actually exploitable in a specific product (for example the vulnerable function is never called). A **VEX** document states the exploitability status of a vulnerability for a product.

| VEX Status | Meaning |
| --- | --- |
| `not_affected` | Product is not affected (with a justification such as `vulnerable_code_not_in_execute_path`) |
| `affected` | Product is affected; action recommended |
| `fixed` | Fixed in this version |
| `under_investigation` | Assessment in progress |

VEX can be expressed in CycloneDX (`vulnerabilities` section), CSAF, or OpenVEX. VEX reduces alert noise but must be produced by someone who has actually analyzed reachability, so treat unreviewed automated VEX statements with caution.

#### Fleet-Level Queries

Store SBOMs in a searchable system (Dependency-Track, a database, or a graph store) keyed by device or release ID. This allows queries such as "which fleet units run `libwebp` below version X" once a vulnerability is announced, and lets update campaigns target only affected units.

### Quality and Validation

Generated SBOMs are frequently incomplete or noisy. Assess them along these dimensions:

| Quality Dimension | Check |
| --- | --- |
| Schema validity | Validate against the official JSON schema (CycloneDX) or SPDX validators |
| Completeness | Compare against the OS package database, lockfiles, and known vendored code |
| Identifier accuracy | Verify purls resolve to real packages; check for missing versions |
| Relationship coverage | Confirm a dependency graph exists, not only a flat list |
| Freshness | SBOM generated from the same commit/digest as the shipped artifact |
| Minimum elements | NTIA fields present (supplier, name, version, identifiers, relationships, author, timestamp) |

```bash
# Validation examples
cyclonedx validate --input-file sbom.cdx.json --fail-on-errors     # CycloneDX CLI
pyspdxtools -i sbom.spdx.json                                       # SPDX Python tools
```

Tool names and CLI arguments differ across versions; verify against current documentation.

### Common Pitfalls

- **Scanning the source tree only**: misses OS libraries, base image layers, and transitive dependencies resolved at build time.
- **Scanning a dirty build environment**: dev tools and caches pollute the SBOM. Scan the shipped artifact.
- **Version ranges instead of resolved versions**: `numpy>=1.24` says nothing about what shipped. Record the exact installed version.
- **Missing hashes and identifiers**: prevents reliable matching and integrity verification.
- **Treating SBOM presence as security**: an SBOM is inventory, not assurance. Its value depends on accuracy and on a process that acts on it.
- **Stale SBOMs**: a device that received an OTA update without a corresponding SBOM refresh reports the wrong inventory.
- **Ignoring non-code components**: ML models, datasets, calibration data, and configuration bundles influence behavior. CycloneDX 1.5 and later support ML-BOM concepts (`machine-learning-model` component type) [verify current spec version details].
- **CPE-only matching**: high false-positive and false-negative rates; prefer purl plus a vulnerability source that uses it.
- **Leaking sensitive information**: SBOMs can reveal internal package names, private repository URLs, or file paths. Review before external distribution.
- **Format lock-in**: keep a single internal source of truth and export to both SPDX and CycloneDX on demand, since customers and regulators differ in their requirements.

### Conclusion

SBOM generation turns the implicit composition of a robotics software stack into an explicit, verifiable, queryable record. Reliable results come from combining several capture points (source manifests, build-time instrumentation, image scanning, runtime inventory), emitting standard formats (SPDX or CycloneDX) with strong identifiers such as purl, embedding generation in CI, signing outputs, and connecting them to continuous vulnerability monitoring supplemented by VEX. The technology is straightforward; the difficult parts are completeness for C/C++ and vendored code, supplier-provided components such as firmware, and keeping field inventories synchronized with what is actually running on robots.

**Next Steps**

- Generate CycloneDX and SPDX SBOMs for a container image with Syft, then validate them against the official schemas.
- Add a build-time hook to a CMake or Conan project that records linked dependencies, and merge the result with an image-level SBOM.
- Deploy Dependency-Track, ingest release SBOMs for two device images, and practice a "which units contain component X" query.
- Sign an SBOM with `cosign`, attach it as an OCI attestation, and write a verification step that pins the expected signer identity.
- Author an OpenVEX or CycloneDX VEX statement for one false-positive finding, including a justification.

**Related Topics**

- SPDX and CycloneDX specification details (versions, profiles, ML-BOM, HBOM)
- Package URL (purl) specification and vulnerability database matching (OSV, NVD)
- VEX, CSAF, and OpenVEX
- SLSA provenance levels and in-toto attestations
- Sigstore (cosign, Fulcio, Rekor) and signature verification
- Reproducible and hermetic builds (Bazel, Nix, Yocto)
- Yocto and Buildroot SBOM support for embedded robotics
- ROS 2 dependency management with rosdep and `package.xml`
- Software supply chain regulations (EU Cyber Resilience Act, US EO 14028, IEC 62443)
- License compliance workflows (ORT, ScanCode, REUSE)
- Over-the-air update frameworks and device inventory synchronization