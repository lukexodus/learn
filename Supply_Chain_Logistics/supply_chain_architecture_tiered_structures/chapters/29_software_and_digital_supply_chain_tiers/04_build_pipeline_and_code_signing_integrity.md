## Build Pipeline and Code Signing Integrity


### Definition and Scope

Build pipeline and code signing integrity refers to the set of controls that ensure source code is transformed into a build artifact through a trustworthy, tamper-evident process, and that the resulting artifact can be cryptographically verified as originating from that specific process. This addresses a distinct threat surface from dependency risk: even with perfectly vetted source code and dependencies, an attacker who compromises the build environment, CI/CD configuration, or signing keys can inject malicious code between the "trusted source" stage and the "distributed artifact" stage without ever touching a public repository.

This category encompasses build environment isolation, provenance attestation, artifact signing, and key management, and it is a primary focus of frameworks such as SLSA (Supply-chain Levels for Software Artifacts) and in-toto.

### Threat Model: Where Builds Are Attacked

```mermaid
flowchart LR
    A[Source Repository] -->|"(1) Compromised commit / branch protection bypass"| B[CI/CD Trigger]
    B -->|"(2) Malicious pipeline config / plugin"| C[Build Environment]
    C -->|"(3) Compromised build dependencies"| D[Compiled Artifact]
    D -->|"(4) Stolen or misused signing key"| E[Signed Artifact]
    E -->|"(5) Compromised distribution channel"| F[Package Registry / Release]
    F --> G[End Consumer]
```

Each numbered stage represents a historically exploited attack point. Notable real-world precedent includes the 2020 SolarWinds incident, in which attackers inserted malicious code directly into the build process of the Orion software (stage 2/3), producing artifacts that were legitimately signed by SolarWinds' own valid certificate, making the compromise appear fully authentic to downstream consumers.

### Core Concepts

**Build Provenance**

Metadata describing how an artifact was produced: the source commit hash, the build system identity, the build parameters, and the timestamp. Provenance answers the question "was this artifact built by the process we expect, from the source we expect," independent of whether that source code itself is safe.

**Hermetic Builds**

A build is hermetic when it is fully isolated from external network access and undeclared inputs during execution, meaning the only inputs are the pinned source and explicitly declared, hash-verified dependencies. Hermeticity prevents a compromised or MITM'd network fetch during the build step from silently altering the output.

**Reproducible Builds**

A stronger property than hermeticity: given the same source and build instructions, a reproducible build produces bit-for-bit identical output regardless of when or on what machine it runs. This allows independent third parties to rebuild from public source and verify the published artifact matches, detecting a tampered build pipeline even without access to the original build system's logs.

**Code Signing**

The cryptographic signing of a final artifact (binary, container image, package) using a private key, allowing consumers to verify both authenticity (it came from the claimed publisher) and integrity (it has not been modified since signing) via the corresponding public key.

### SLSA Framework Levels

| Level | Requirement | Guarantees |
| --- | --- | --- |
| SLSA 0 | No requirements | No provenance guarantees |
| SLSA 1 | Build process is fully scripted/automated, provenance exists | Documents how the artifact was built |
| SLSA 2 | Build runs on a hosted build service, provenance is signed | Prevents provenance tampering after the fact |
| SLSA 3 | Build is hardened, isolated per-build, provenance is non-forgeable | Prevents cross-build contamination and provenance forgery even by build service insiders |
| SLSA 4 (legacy v0.1) / Build L3 (v1.0) | Hermetic, reproducible, two-person reviewed source | Highest assurance; source and build both verifiably controlled |

[Note: SLSA's specification restructured between v0.1 (four monolithic levels) and v1.0 (separate tracks for Build, Source, and Dependencies). Consult the current specification at slsa.dev for the authoritative track definitions, as terminology has shifted.]

### Code Signing Architecture

```mermaid
sequenceDiagram
    participant Src as Source Repo
    participant CI as CI/CD Pipeline
    participant KMS as Key Management Service / HSM
    participant Reg as Artifact Registry
    participant Consumer as Consumer / Runtime

    Src->>CI: Trigger build from verified commit
    CI->>CI: Compile artifact
    CI->>KMS: Request signature over artifact hash
    KMS-->>CI: Return signature (private key never leaves KMS)
    CI->>Reg: Publish artifact + signature + provenance
    Consumer->>Reg: Fetch artifact + signature
    Consumer->>Consumer: Verify signature against known public key
    Consumer->>Consumer: Reject if signature invalid or provenance mismatched
```

The critical architectural principle is that the private signing key must never be directly accessible to the build job itself; it should reside in a hardware security module (HSM) or key management service (KMS), with the build pipeline only permitted to request a signing operation, not to export or read the key material.

### Key Points

- **Signing proves authenticity, not safety.** A validly signed artifact only confirms it came from the holder of the private key and is unmodified since signing — it says nothing about whether the signed code itself is malicious, which is why the SolarWinds artifacts passed signature verification.
- **Keyless signing reduces long-term key custody risk.** Sigstore's `cosign` and `fulcio` popularized "keyless" signing, where short-lived certificates are issued based on an OIDC identity (e.g., a CI job's workload identity) at sign time, rather than requiring long-lived private keys to be stored and rotated manually.
- **Provenance must be non-forgeable to matter.** Provenance metadata that the build job itself can freely author and attach provides negligible security benefit if a compromised build job can also just fabricate that metadata; provenance should be generated and signed by infrastructure outside the build job's own control (e.g., the CI platform's control plane, not the job's user-defined script).
- **CI/CD configuration is itself part of the trusted computing base.** Pipeline definition files (`.github/workflows/*.yml`, `Jenkinsfile`, `.gitlab-ci.yml`) and any third-party Actions/plugins they invoke run with the same privilege as the build; a compromised or malicious third-party CI plugin is architecturally equivalent to a compromised dependency.

### Mitigation Architecture

**Branch Protection and Commit Signing**

Requiring signed commits (GPG/SSH) and protected branches with mandatory review before merge ensures the source input to the build is itself attributable and tamper-evident.

**Isolated, Ephemeral Build Runners**

Using single-use, ephemeral build environments (destroyed after each build) prevents persistence of malware or credential theft across builds, and limits the blast radius of any single compromised job.

**Pinned CI Actions and Plugins**

Referencing third-party CI Actions or plugins by immutable commit SHA rather than a mutable tag (e.g., `uses: actions/checkout@<full-sha>` instead of `@v4`) prevents a compromised upstream Action from silently changing behavior on subsequent runs.

**Artifact Signing with Transparency Logs**

Publishing signatures to a public, append-only transparency log (e.g., Sigstore's Rekor) creates an auditable, tamper-evident record of every signing event, allowing detection of unauthorized signatures issued under a compromised identity.

**In-toto Attestation Chains**

The in-toto framework allows each step in a multi-stage pipeline (checkout, build, test, package) to produce a signed attestation of what it did, forming a verifiable chain of custody that a final policy check can validate end-to-end before allowing deployment.

### Example: Verifying a Signed Container Image

```mermaid
flowchart TD
    A[Pull container image + signature] --> B{Signature valid against trusted public key?}
    B -->|No| C[Reject deployment]
    B -->|Yes| D{Provenance matches expected source repo/commit?}
    D -->|No| C
    D -->|Yes| E{SLSA level meets policy threshold?}
    E -->|No| C
    E -->|Yes| F[Admit to deployment]
```

This verification flow is commonly enforced at the Kubernetes admission-controller layer, where a policy engine (e.g., Kyverno or OPA/Gatekeeper integrated with Sigstore's policy-controller) blocks any container image from being scheduled unless it presents a valid signature and satisfying provenance, preventing unsigned or tampered images from reaching production regardless of how they entered the registry.

### Governance Practices

- **Mandatory signature verification at every deployment gate**, not only at initial publish, since an artifact could be swapped in the registry between publish and deploy time.
- **Key rotation and access audit schedules** for any long-lived signing keys, with strict least-privilege scoping over which pipelines/identities are authorized to request signatures.
- **Immutable, append-only build logs** retained independently of the build system itself, so a compromised build system cannot retroactively erase evidence of tampering.
- **Regular pipeline configuration audits**, treating `.yml`/pipeline-as-code files with the same review rigor as production application code, since they carry equivalent execution privilege. [Inference: the appropriate audit cadence depends heavily on deployment frequency and organizational risk tolerance, so this should be calibrated per environment rather than treated as a universal fixed interval.]

### Related Topics

- SLSA framework build and source tracks in detail
- Sigstore ecosystem: cosign, fulcio, rekor
- In-toto attestation and layout policies
- Reproducible builds tooling (e.g., diffoscope, reproducible-builds.org)
- Kubernetes admission control for image signing policy
- Hardware security modules (HSMs) and KMS-backed signing
- CI/CD pipeline hardening checklists
- SolarWinds and Codecov incident case studies