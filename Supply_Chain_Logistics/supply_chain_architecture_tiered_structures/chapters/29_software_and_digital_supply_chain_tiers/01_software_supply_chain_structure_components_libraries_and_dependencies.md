## Software Supply Chain Structure: Components, Libraries, and Dependencies

### Conceptual Overview

Software supply chain structure describes the network of first-party code, third-party libraries, open-source packages, build tooling, and infrastructure that together produce a deployable software artifact. The same core principle underlying physical supply chain tiers applies here: a finished application is rarely built entirely by its own developers, and risk concentrates wherever a small number of shared, often unpaid or under-resourced, upstream components are depended on by a disproportionately large number of downstream consumers.

### Component and Dependency Taxonomy

**Key Points**

- **First-party code**: code authored and maintained directly by the organization producing the software; the innermost, most directly controlled tier of the software supply chain.
- **Direct dependencies**: third-party libraries or packages explicitly declared in a project's manifest (e.g., `package.json`, `requirements.txt`, `pom.xml`), representing the software equivalent of Tier 1 suppliers.
- **Transitive dependencies**: dependencies of dependencies, pulled in indirectly without explicit developer selection; these form the deeper tiers (Tier 2, Tier 3, and beyond) and are the primary source of the visibility gap that affects modern software the same way sub-tier visibility gaps affect physical supply chains.
- **Build and toolchain dependencies**: compilers, package managers, CI/CD runners, and build scripts that transform source code into a deployable artifact; a compromise here can inject malicious content without altering the visible source code at all, making this category a distinct and often under-assessed risk tier.
- **Runtime and infrastructure dependencies**: base container images, operating system packages, and cloud service dependencies that the finished artifact relies on during execution rather than during build, extending the supply chain boundary beyond the compiled artifact itself.

```mermaid
flowchart TD
    A[First-Party Code] --> E[Deployable Artifact]
    B[Direct Dependencies] --> E
    C[Transitive Dependencies] --> B
    D[Build/Toolchain Dependencies] --> E
    F[Runtime/Infrastructure Dependencies] --> E
    C -.->|visibility gap| G[Deep Sub-Tier Risk]
```

### Dependency Graph Structure

**Key Points**

- A dependency graph is a directed structure where nodes represent packages and edges represent "depends on" relationships; unlike a simple tree, real-world dependency graphs commonly contain shared nodes referenced by multiple parents (diamond dependencies) and, in some ecosystems, cyclic relationships.
- **Version resolution**: package managers resolve which specific version of a shared transitive dependency is actually installed when multiple direct dependencies request different version ranges of the same package, using ecosystem-specific resolution algorithms (e.g., nearest-wins, semantic-version range satisfaction, or lockfile-pinned resolution).
- **Lockfiles**: manifests such as `package-lock.json`, `Pipfile.lock`, or `Cargo.lock` pin exact resolved versions (often including a cryptographic hash) so that a build is reproducible across environments and time, rather than re-resolving potentially different versions on every install.
- Empirical research into declared dependency graphs recorded in Software Bills of Materials has found that a substantial share of examined SBOMs contain incomplete or missing edge information, meaning the declared graph does not always accurately represent the actual dependency relationships present in the built artifact — a structural limitation relevant to any vulnerability analysis performed against SBOM data rather than the actual resolved build.

### Software Bill of Materials (SBOM)

**Key Points**

- An SBOM is a formal, machine-readable inventory of all components, libraries, and dependencies making up a software artifact, along with the supply-chain relationships between them — functionally the software equivalent of the multi-tier supply chain mapping described for physical goods.
- **Dominant formats**: SPDX (an ISO/IEC standard) and CycloneDX (standardized as ECMA-424) are the two widely adopted, tool-interoperable SBOM formats; most current tooling can produce both.
- **Regulatory landscape (as of 2026)**: CISA, together with the NSA, FBI, and international partners, published updated "2026 Minimum Elements for a Software Bill of Materials" guidance in mid-2026, replacing the 2021 NTIA baseline and expanding required data fields from seven to seventeen, including digital signatures, component hashes, and licensing information; this guidance establishes information producers can supply and procuring organizations can request but does not itself create a new legal mandate. Separately, U.S. federal SBOM policy shifted in 2025–2026 toward a more agency-led, risk-based approach rather than uniform attestation requirements, while the EU Cyber Resilience Act imposes SBOM-related obligations on manufacturers of products with digital elements, with key application dates in 2026 and 2027.
- **Adoption gap**: industry survey data from 2026 indicates a majority of organizations generating SBOMs report improved vulnerability-mitigation efficiency, while a larger majority simultaneously report the generation process itself as operationally challenging — indicating that tooling maturity has not fully caught up to the practice's recognized value. [Unverified: these figures come from a single vendor-published industry survey rather than an independently replicated study, and should be treated as directional rather than precise.]

### Software Composition Analysis (SCA)

**Key Points**

- SCA tooling automatically scans a codebase or build artifact to identify every open-source and third-party dependency present, generating or validating an SBOM and cross-referencing identified components against known vulnerability databases.
- Effective SCA implementations integrate directly into the CI/CD pipeline so that newly introduced dependencies are vetted against organizational security policy before reaching production, rather than being discovered only through periodic, disconnected audits.
- SCA output quality is directly limited by the completeness of the underlying dependency graph data; the same declared-versus-actual graph gap noted in SBOM structure above means SCA tools relying purely on manifest-declared dependencies (rather than the actual resolved build) can miss vulnerable transitive components.

### Provenance and Attestation

**Key Points**

- **Provenance**: verifiable metadata describing how a software artifact was built — including the source repository commit, build environment, and toolchain used — allowing a consumer to confirm the artifact was produced through an expected, unmodified build process rather than tampered with at any stage.
- **Cryptographic signing**: signing SBOMs and build artifacts with verifiable certificates allows downstream consumers to confirm both authorship and integrity, addressing a trust gap that an unsigned SBOM alone does not close — an SBOM only being useful, per current industry framing, when paired with provenance attestation and cryptographic signatures rather than treated as a standalone artifact.
- **Framework alignment**: provenance and attestation practices are commonly structured around supply-chain integrity frameworks (e.g., SLSA-style build-level maturity models) that define increasing levels of build isolation, source verification, and provenance completeness, conceptually analogous to the staged maturity progression used in physical-world resilience maturity assessment.

### Concentration Risk in Open-Source Ecosystems

**Key Points**

- A small number of foundational open-source packages are depended on, directly or transitively, by an extremely large share of the software ecosystem, creating concentration risk structurally identical to the single-source Tier 2/Tier 3 supplier concentration problem described in physical supply chains — a compromise or failure in one such package can cascade across an enormous and largely invisible downstream footprint.
- Many critical open-source components are maintained by small, often unpaid or under-resourced maintainer groups, meaning the "supplier" at the root of a widely-relied-upon dependency may lack the organizational resilience capacity (dedicated security response, succession planning) that a commercial Tier 1 supplier would typically be expected to maintain.
- Recent supply chain attacks propagating through popular package registries (compromised or malicious packages published under trusted names, sometimes self-replicating across a package's own dependents) illustrate this concentration risk materializing directly, with a single compromised widely-used package capable of affecting hundreds of downstream packages in a short period. [Inference: the specific scale and mechanics of any individual attack campaign evolve quickly and should be verified against current threat intelligence rather than treated as a static reference point.]

```mermaid
flowchart LR
    A[Compromised Upstream Package] --> B[Direct Dependents]
    B --> C[Transitive Dependents]
    C --> D[Downstream Applications]
    A -.->|self-propagating variants| B
```

### Integration with Broader Resilience Practice

**Key Points**

- **Business Impact Analysis extension**: organizations should extend BIA-style criticality ranking to software dependencies themselves, identifying which components represent single points of failure analogous to single-sourced physical materials, and prioritizing SBOM depth and monitoring accordingly rather than uniformly across the entire dependency tree.
- **Multi-tier visibility parallel**: the transitive dependency visibility gap in software is structurally the same problem addressed by sub-tier resilience cascading programs in physical supply chains — direct dependencies are visible and manageable, while deeper transitive dependencies require deliberate tooling investment (SCA, SBOM generation) to surface at all.
- **Incident response linkage**: a newly disclosed vulnerability in a widely-used dependency functions as a trigger condition comparable to those defined in recovery playbooks, and organizations with accurate, current SBOMs can answer exposure questions in a compressed timeframe compared to those relying on manual dependency auditing.

**Related Topics**

- Vulnerability Management and Patch Response in Dependency Chains
- Provenance, Signing, and Build Integrity Frameworks (SLSA)
- Open-Source Maintainer Sustainability and Concentration Risk
- Software Bill of Materials Regulatory Compliance (CRA, CISA Guidance)
- CI/CD Pipeline Security and Build System Hardening
- Container and Base Image Supply Chain Risk