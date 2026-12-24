## Configuration Management of V&V Artifacts


### Overview

Configuration Management (CM) is the discipline of identifying, controlling, recording, and auditing the state of work products over time so that any past state can be reproduced and any change is deliberate and traceable. In Verification & Validation (V&V), CM applies not only to the system under test (SUT) but to every artifact that produces or supports a verification verdict: test plans, requirements baselines, test cases, test scripts, test data, simulation models, environment definitions, tool versions, and the test results themselves.

The central problem CM solves for V&V is **verdict reproducibility**. A test result is only evidence if a third party can determine exactly what was tested, with what, in what environment, against which requirements, and by which procedure. Without CM, a "pass" is an anecdote.

**Key Points**

- A V&V verdict is a function of many inputs: $\text{verdict} = f(\text{SUT version}, \text{test version}, \text{test data}, \text{environment}, \text{tool versions}, \text{requirements baseline}, \text{configuration parameters})$.
- Each input must be uniquely identified and retrievable; otherwise the verdict cannot be reproduced or defended in an audit.
- CM for V&V spans software (unit through system testing) and robotics (hardware-in-the-loop, simulation, field trials), where physical and environmental variables add extra configuration items.
- Standards commonly referencing CM for V&V include ISO/IEC/IEEE 12207, ISO/IEC/IEEE 15288, ISO/IEC/IEEE 29119, IEEE 828, DO-178C (avionics), ISO 26262 (automotive), IEC 61508 (functional safety), and IEC 62304 (medical device software). Exact clause requirements vary by standard and edition; consult the current text for compliance work.

---

### Core CM Activities Applied to V&V

CM is conventionally decomposed into five activities. Each has a specific V&V interpretation.

| CM Activity | General Meaning | V&V Interpretation |
| --- | --- | --- |
| Configuration Identification | Define what is controlled and how it is named | Assign unique IDs and versions to test cases, datasets, models, environments, and results |
| Configuration Control | Govern how changes are proposed, evaluated, and approved | Change control for test cases, acceptance criteria, and tool upgrades |
| Configuration Status Accounting | Record and report the state of items | Report which tests ran against which build, which are stale, which baselines are current |
| Configuration Audit | Verify that items match their specification | Confirm results trace to the correct artifacts; verify baselines are complete |
| Release/Build Management | Assemble and deliver controlled versions | Package a reproducible test campaign (tests, data, environment, tools) |

---

### V&V Artifacts Under Configuration Control

#### Configuration Item (CI) Taxonomy

A **Configuration Item (CI)** is any artifact placed under formal identification and change control. A practical V&V CI taxonomy:

| Category | Examples | Typical Storage |
| --- | --- | --- |
| Planning artifacts | Master test plan, V&V plan, test strategy, safety case | Document repository / VCS |
| Requirements artifacts | Requirements baseline, traceability matrix, acceptance criteria | Requirements tool / VCS |
| Test design artifacts | Test cases, test procedures, test oracles, scenarios | VCS |
| Test code | Unit tests, integration tests, scripts, fixtures, mocks, stubs | VCS |
| Test data | Input vectors, golden files, recorded sensor logs, rosbags, datasets | Artifact store / Git LFS / DVC |
| Models | Simulation worlds, plant models, digital twins, robot URDF/SDF | VCS + artifact store |
| Environment definitions | Dockerfiles, Ansible playbooks, Nix flakes, lockfiles, HIL rig wiring | VCS |
| Tooling | Compiler, test framework, coverage tool, static analyzer (with version and qualification evidence) | Container image / tool registry |
| Results and evidence | Logs, reports, coverage data, screenshots, waveforms, review records | Immutable artifact store |
| Defect records | Bug reports, deviations, waivers | Issue tracker |

**Example**

A minimal CI identification scheme:

```text
CI-ID format:  <PROJECT>-<CATEGORY>-<SEQ>@<VERSION>

NAV-TC-0142@2.3.0     Test case 142 for navigation subsystem, version 2.3.0
NAV-DS-0007@1.0.1     Dataset 7 (recorded lidar sweep), version 1.0.1
NAV-ENV-0003@5        Environment image 3, revision 5
NAV-RES-2025-0412-01  Result set from campaign run on 2025-04-12
```

---

### Configuration Identification

#### Naming and Versioning

Identification requires that each CI has (1) a unique identifier, (2) a version or revision, and (3) a defined status. Common versioning approaches:

- **Semantic Versioning (SemVer)** `MAJOR.MINOR.PATCH`: suits test libraries and shared fixtures where compatibility matters. A change to a test oracle's expected behavior is arguably a MAJOR change because it can flip verdicts.
- **Content-addressed identifiers**: hashes (for example, Git commit SHAs, container image digests `sha256:...`) uniquely identify content and are tamper-evident.
- **Date or build-number stamps**: convenient for results and campaign runs, but weak as sole identifiers because they do not encode content.

Content-addressed identification is generally preferred for evidence because it detects silent modification.

#### Baselines

A **baseline** is a formally approved, immutable snapshot of a set of CIs that serves as the reference for subsequent work and change control.

Common V&V baselines:

| Baseline | Contents | Purpose |
| --- | --- | --- |
| Requirements baseline | Approved requirement set with IDs and versions | Fix what is being verified against |
| Test baseline | Test cases, procedures, oracles approved for a campaign | Fix how verification is performed |
| Product baseline | SUT build with source, binaries, build config | Fix what is being verified |
| Environment baseline | Environment definitions, tool versions, HIL rig configuration | Fix where verification is performed |
| Campaign baseline | Union of the above plus results | Provide a complete, auditable evidence package |

**Key Points**

- Baselines are immutable: changes create a new baseline, never an in-place edit.
- Record each baseline with a tag or label plus the underlying content hashes.
- A campaign baseline should be constructible from a single manifest (see below).

---

### Configuration Control

#### Change Control Process

Changes to V&V artifacts must be controlled because a modified test can change a verdict without any change to the SUT. Typical change categories requiring control:

- Editing an expected value or tolerance in a test oracle.
- Relaxing or tightening acceptance thresholds.
- Deleting, disabling, or quarantining a test.
- Upgrading a compiler, simulator, or test framework.
- Replacing a dataset or regenerating golden files.
- Modifying an environment definition or HIL rig wiring.

```mermaid
flowchart TD
    A[Change Request raised] --> B[Impact analysis]
    B --> C{Affects verdicts,<br/>baselines, or<br/>traceability?}
    C -- Yes --> D[Change Control Board review]
    C -- No --> E[Peer review only]
    D --> F{Approved?}
    E --> F
    F -- No --> G[Rejected / returned]
    F -- Yes --> H[Implement on branch]
    H --> I[Re-verify affected tests<br/>regression subset]
    I --> J[Merge + update baseline]
    J --> K[Update traceability +<br/>status accounting]
```

#### Impact Analysis

For each change, determine the set of affected items using traceability links. Formally, if $T$ is the set of CIs and $L \subseteq T \times T$ is the traceability relation, the impact set of a changed item $c$ is the transitive closure of dependents:

$$\text{Impact}(c) = \{ t \in T \mid (c, t) \in L^{+} \}$$

where $L^{+}$ denotes the transitive closure of $L$. In practice this yields: which requirements are affected, which test cases must be re-executed, and which previously issued results become stale.

#### Branching and Review Strategy

A commonly used pattern for V&V artifacts stored in version control:

- **Trunk-based or protected mainline**: mainline represents the current approved test baseline; changes arrive through reviewed pull requests.
- **Release branches or tags** freeze campaign baselines.
- **Mandatory review** for oracle, threshold, and environment changes; CODEOWNERS-style rules can route these to qualified reviewers.
- **Independence**: safety standards often require that verification be independent of development. [Inference] In practice this frequently translates into separate reviewers or separate repositories/permissions for test artifacts versus production code, though the degree of independence required depends on the standard and integrity level.

**Example**

Sample repository protection configuration (GitHub-style CODEOWNERS):

```text
# Changes to oracles and thresholds require V&V lead approval
/tests/oracles/            @org/vv-leads
/tests/acceptance/         @org/vv-leads @org/safety-assessors
/environments/             @org/vv-infra
/data/golden/              @org/vv-leads
```

---

### Storage Strategies by Artifact Type

Different artifacts have different size, mutability, and diffability characteristics.

| Artifact | Recommended Approach | Rationale |
| --- | --- | --- |
| Text: test code, plans, configs | Git (or equivalent VCS) | Diffable, reviewable, small |
| Large binaries: datasets, rosbags, models | Git LFS, DVC, or content-addressed object store | Avoid bloating repositories; keep hash in VCS |
| Container/environment images | Registry with immutable digests | Reproducible environments |
| Results and evidence | Write-once object storage with retention policy | Prevent tampering; support audit |
| Requirements | Requirements tool with baselining, or text-in-VCS | Link to test cases |

#### Data Version Control Example (DVC)

```bash
# Track a large recorded dataset without storing it in Git
dvc add data/lidar_sweeps_v1.bag
git add data/lidar_sweeps_v1.bag.dvc data/.gitignore
git commit -m "Add lidar sweep dataset v1"
git tag dataset-lidar-v1.0.0

# Reproduce exact dataset at a later time
git checkout dataset-lidar-v1.0.0
dvc checkout
```

The `.dvc` file contains a content hash, so the Git history pins the exact dataset bytes.

**Output**

```text
$ dvc status
Data and pipelines are up to date.
```

---

### Environment and Toolchain Configuration

#### Why Environments Are Configuration Items

Identical test code can yield different results under different compilers, library versions, operating systems, GPUs, floating-point modes, simulator versions, or timing. Environment drift is a leading cause of unreproducible verdicts and of flaky tests.

#### Techniques for Pinning Environments

| Technique | Mechanism | Notes |
| --- | --- | --- |
| Lockfiles | `poetry.lock`, `package-lock.json`, `Cargo.lock`, `requirements.txt` with hashes | Pin transitive dependencies |
| Containers | Dockerfile + image digest | Pin OS userland; kernel and hardware still vary |
| Hermetic builds | Bazel, Nix | Aim for bit-for-bit reproducible builds; effort and ecosystem coverage vary |
| Infrastructure as Code | Ansible, Terraform | Reproduce HIL or CI infrastructure |
| Hardware manifests | Serial numbers, firmware versions, calibration certificates | Physical rigs and robots |

**Example**

A pinned Dockerfile for a robotics test environment:

```dockerfile
# Pin base image by digest, not by mutable tag
FROM ros@sha256:<digest-recorded-at-baseline-time>

# Pin package versions explicitly
RUN apt-get update && apt-get install -y \
      ros-humble-navigation2=1.1.* \
      gazebo=11.* \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.lock /tmp/requirements.lock
RUN pip install --require-hashes -r /tmp/requirements.lock
```

Note: version wildcards such as `1.1.*` only partially pin dependencies. For strict reproducibility, pin exact versions and record the resolved set in the manifest. Package repository contents may change over time, which can affect rebuilds.

#### Tool Qualification and Configuration

In regulated domains, tools that could introduce or fail to detect errors may require **tool qualification** (for example, DO-330 for avionics, ISO 26262-8 tool confidence levels, IEC 61508 tool classification). The specific process and required evidence depend on the standard and the tool's impact. From a CM viewpoint, a qualified tool is identified by exact version, configuration, and installation, and any upgrade may invalidate the qualification until reassessed.

---

### Test Campaign Manifests

A **campaign manifest** is a single machine-readable document that pins every input of a verification run. It is the practical mechanism for verdict reproducibility.

**Example**

```yaml
campaign:
  id: NAV-CAMP-2025-0412
  date: 2025-04-12
  purpose: Release candidate regression

sut:
  repo: git@example.org:robot/nav-stack.git
  commit: 9f3c2ab41d7e...
  build_id: bld-88214
  artifact_digest: sha256:4be1...

requirements_baseline:
  tag: REQ-BL-3.2
  commit: c71a09de...

test_baseline:
  repo: git@example.org:robot/nav-tests.git
  tag: TEST-BL-3.2.1
  commit: 0d4e77b1...

datasets:
  - id: NAV-DS-0007
    version: 1.0.1
    sha256: a91c...

environment:
  image: registry.example.org/nav-env@sha256:7de0...
  simulator: gazebo 11.14.0
  hil_rig:
    id: HIL-RIG-02
    firmware: 2.4.1
    calibration_cert: CAL-2025-0093

tools:
  test_framework: pytest 8.2.0
  coverage_tool: coverage 7.5.1
  analyzer: clang-tidy 17.0.6

results:
  location: s3://vv-evidence/NAV-CAMP-2025-0412/
  manifest_sha256: 3f7b...
```

**Key Points**

- The manifest is itself a CI and should be committed and hashed.
- Generating the manifest automatically in the CI pipeline reduces transcription errors.
- Store the manifest alongside the results so evidence and inputs remain coupled.

---

### Traceability and Status Accounting

#### Traceability Links

Traceability connects requirements, design elements, test cases, results, and defects. Bidirectional traceability supports two audit questions:

- Forward: does every requirement have verification coverage?
- Backward: does every test trace to a requirement, hazard, or other justification?

```mermaid
flowchart LR
    R[Requirement<br/>REQ-142@v3] --> TC[Test Case<br/>NAV-TC-0142@2.3.0]
    TC --> RES[Result<br/>NAV-RES-2025-0412-01]
    RES --> CAMP[Campaign Manifest<br/>NAV-CAMP-2025-0412]
    CAMP --> SUT[SUT Build<br/>bld-88214]
    CAMP --> ENV[Environment<br/>sha256:7de0...]
    CAMP --> DS[Dataset<br/>NAV-DS-0007@1.0.1]
    TC -.finds.-> D[Defect<br/>BUG-771]
    D -.fixed in.-> SUT
```

#### Coverage of Traceability

A simple traceability coverage metric:

$$C_{\text{trace}} = \frac{|\{ r \in R \mid \exists\, t \in T,\ (r,t) \in L \}|}{|R|}$$

where $R$ is the set of requirements, $T$ the set of test cases, and $L$ the trace links. Note that link existence does not imply adequate verification; it only indicates that some test is associated.

#### Status Accounting Reports

Status accounting answers current-state questions. Useful reports:

| Report | Question Answered |
| --- | --- |
| Baseline inventory | Which CI versions constitute baseline X? |
| Stale-result report | Which results were produced against a superseded SUT, test, or environment? |
| Change log | What changed between baseline X and Y, and who approved it? |
| Open deviation/waiver list | Which failing or skipped tests are formally accepted, and until when? |
| Coverage-by-baseline | Which requirements are verified in the current baseline? |

**Example**

A script that flags stale results by comparing manifest hashes:

```python
import json
from pathlib import Path

def load(path):
    return json.loads(Path(path).read_text())

def is_stale(result_manifest, current_baseline):
    """A result is stale if any pinned input differs from the current baseline."""
    checks = {
        "sut_commit": result_manifest["sut"]["commit"] == current_baseline["sut"]["commit"],
        "test_commit": result_manifest["test_baseline"]["commit"] == current_baseline["test_baseline"]["commit"],
        "env_image": result_manifest["environment"]["image"] == current_baseline["environment"]["image"],
    }
    stale_reasons = [k for k, ok in checks.items() if not ok]
    return stale_reasons

result = load("evidence/NAV-CAMP-2025-0412/manifest.json")
baseline = load("baselines/current.json")
reasons = is_stale(result, baseline)
print("STALE:" , reasons if reasons else "none")
```

**Output**

```text
STALE: ['sut_commit', 'env_image']
```

---

### Configuration Audits

Two classical audits, adapted for V&V:

- **Functional Configuration Audit (FCA)**: verifies that the SUT has met the verification objectives, meaning the required tests were executed and results are acceptable and traceable.
- **Physical Configuration Audit (PCA)**: verifies that the as-built or as-delivered configuration matches its documentation, meaning the delivered artifacts correspond to the recorded baseline.

An audit checklist for a V&V baseline:

- [ ] All CIs in the manifest exist and their hashes match.
- [ ] Every requirement in scope has at least one linked, executed test.
- [ ] All executed tests ran against the declared SUT commit and environment.
- [ ] All deviations, waivers, skipped, and quarantined tests are recorded with owner and expiry.
- [ ] Tool versions match qualification records where required.
- [ ] Results are stored in write-once storage and hashes verify.
- [ ] Approvals and reviews are recorded for oracle and threshold changes.

---

### CM in CI/CD Pipelines

Automating CM reduces human error and produces evidence as a by-product of normal work.

```mermaid
flowchart TD
    A[Commit / PR] --> B[Checkout pinned SUT + tests]
    B --> C[Build in pinned environment]
    C --> D[Run tests]
    D --> E[Generate campaign manifest<br/>with hashes]
    E --> F[Sign manifest + results]
    F --> G[Upload to immutable evidence store]
    G --> H[Update traceability +<br/>status dashboard]
    H --> I{Gate: policy checks<br/>pass?}
    I -- Yes --> J[Promote / tag baseline]
    I -- No --> K[Block + raise deviation]
```

**Example**

A GitHub Actions job fragment that records inputs and archives evidence:

```yaml
jobs:
  verify:
    runs-on: ubuntu-22.04
    container:
      image: registry.example.org/nav-env@sha256:7de0...
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Record configuration
        run: |
          python tools/make_manifest.py \
            --sut-commit "$GITHUB_SHA" \
            --out evidence/manifest.json

      - name: Run tests
        run: pytest tests/ --junitxml=evidence/junit.xml

      - name: Hash evidence
        run: sha256sum evidence/* > evidence/SHA256SUMS

      - name: Archive evidence
        uses: actions/upload-artifact@v4
        with:
          name: campaign-${{ github.run_id }}
          path: evidence/
          retention-days: 365
```

Pin third-party actions by commit SHA rather than mutable tag where supply-chain integrity matters. Retention limits of hosted CI artifact storage may be shorter than regulatory retention requirements; long-term evidence typically needs a separate archive.

---

### Robotics-Specific Considerations

Robotics V&V adds configuration items that pure software lacks.

| Area | Configuration Concern | Practice |
| --- | --- | --- |
| Hardware | Robot revision, sensor models, firmware, calibration | Hardware bill of materials (BOM), serial numbers, calibration certificates as CIs |
| Simulation | Simulator version, physics engine, world files, random seeds | Pin versions; record seeds; version world/model files |
| Sensor data | Recorded logs (rosbags, MCAP), timestamps, frame conventions | Content-hash datasets; version metadata and TF trees |
| HIL rigs | Wiring, signal mappings, I/O configuration | Version rig definitions; record rig ID per campaign |
| Field trials | Location, weather, terrain, payload, operator | Structured field-test records linked to campaign manifest |
| Middleware | ROS distro, DDS vendor and QoS settings, parameter files | Version launch files and parameter YAML |
| Machine learning components | Model weights, training data, hyperparameters, inference runtime | Version models and data; record training provenance |

#### Reproducibility Limits

Even with rigorous CM, some sources of nondeterminism resist control: thread scheduling, network timing, GPU nondeterminism, sensor noise, and real-world environmental variation. [Inference] For such systems, CM typically aims for *statistical* reproducibility (results within defined tolerances across repeated runs) rather than bit-exact reproducibility. Recording random seeds, scheduler configuration, and run counts supports this.

**Example**

Recording simulation determinism parameters in a scenario file:

```yaml
scenario:
  id: NAV-SCN-0031
  version: 1.2.0
  world_file: worlds/warehouse_v4.sdf
  world_sha256: 5c2a...
  physics:
    engine: ode
    step_size: 0.001
  random_seed: 424242
  repetitions: 30
  acceptance:
    metric: goal_reached_rate
    threshold: 0.95
```

---

### Handling Test Result Integrity

Evidence must resist accidental and deliberate alteration.

- **Immutability**: store results in write-once (WORM) or versioned object storage with object lock.
- **Integrity hashing**: compute and store SHA-256 (or stronger) of every result file; store the hash list in the manifest.
- **Signing**: cryptographically sign manifests so authorship and integrity are verifiable (for example, with Sigstore/cosign or GPG). Key management practices determine the actual trust level.
- **Retention**: define retention periods per applicable standard and contract; safety-critical domains often require retention for the product lifetime plus a defined period. [Unverified] Specific retention durations differ by standard, jurisdiction, and contract, so confirm the requirement for your context.
- **Chain of custody**: log who generated, moved, or accessed evidence, particularly for regulated submissions.

**Example**

```bash
# Hash and sign a campaign manifest
sha256sum evidence/manifest.json > evidence/manifest.json.sha256
cosign sign-blob --key cosign.key \
    --output-signature evidence/manifest.sig \
    evidence/manifest.json

# Later: verify
cosign verify-blob --key cosign.pub \
    --signature evidence/manifest.sig \
    evidence/manifest.json
```

---

### Managing Test Debt: Flaky, Quarantined, and Waived Tests

CM must also govern deviations from the nominal test baseline.

| State | Definition | CM Requirement |
| --- | --- | --- |
| Active | Runs and gates the release | Version-controlled, owned |
| Quarantined | Temporarily excluded due to flakiness or environment issues | Recorded with reason, owner, and expiry date |
| Waived | Known failure accepted for a defined scope | Formal deviation record with approval and risk assessment |
| Retired | Permanently removed | Change record with justification; link to superseding tests |
| Stale | Not re-executed against current baseline | Flagged by status accounting |

Silently disabling a test is a configuration change with verdict impact and must go through change control.

---

### Metrics for CM Health

| Metric | Definition | Signal |
| --- | --- | --- |
| Reproducibility rate | Fraction of sampled past campaigns that reproduce the original verdict when rebuilt from manifest | Effectiveness of pinning |
| Stale-result ratio | Results against superseded baselines divided by total current results | Currency of evidence |
| Unlinked-test ratio | Tests without a requirement or hazard link divided by total tests | Traceability hygiene |
| Uncontrolled-change count | Oracle/threshold changes merged without required review | Process compliance |
| Manifest completeness | Fraction of campaigns with a complete, hash-verified manifest | Audit readiness |
| Quarantine age | Mean and max age of quarantined tests | Test debt |

The reproducibility rate can be estimated as:

$$P_{\text{repro}} = \frac{n_{\text{match}}}{n_{\text{sampled}}}$$

where $n_{\text{match}}$ is the number of re-executed campaigns whose verdicts match the original and $n_{\text{sampled}}$ is the number re-executed. For nondeterministic systems, define "match" statistically (for example, metric within a confidence interval) rather than as an exact equality.

---

### Common Pitfalls

- **Mutable references**: pinning to tags like `latest` or branch names instead of digests or commits. Tags and branches can move.
- **Unrecorded environment**: recording SUT version but not compiler, simulator, or dataset versions.
- **Golden-file regeneration without review**: updating expected outputs to make failing tests pass, which erases the oracle's independence.
- **Shared mutable test data**: tests that modify shared datasets, causing order-dependent results.
- **Orphaned results**: result files stored without a manifest linking them to inputs.
- **Tool drift**: automatic tool upgrades invalidating prior evidence or qualification.
- **Traceability rot**: links created once and never maintained as requirements and tests evolve.
- **Over-baselining**: freezing so many items with heavyweight process that teams bypass CM; scale rigor to risk and integrity level.
- **Confusing backup with CM**: backups preserve bytes but not identification, control, or traceability.

---

### Scaling Rigor to Risk

CM effort should be proportionate to the consequence of an undetected verification failure.

| Context | Typical CM Rigor |
| --- | --- |
| Research prototype, internal tooling | Lightweight: Git, lockfiles, tagged releases |
| Commercial software product | Moderate: protected branches, CI-generated manifests, retained results |
| Safety-related systems (automotive, industrial) | High: formal baselines, change control boards, tool confidence evaluation, independent review |
| Safety-critical certified systems (avionics, medical, rail) | Very high: formal FCA/PCA, tool qualification, long-term evidence retention, regulator-facing records |

The specific obligations at each level are defined by the applicable standard and integrity level and may differ from this generalization.

---

### Implementation Roadmap

A pragmatic adoption sequence for a team starting from little CM:

1. **Put everything text-based in version control** (tests, plans, configs, environment definitions).
2. **Pin dependencies** with lockfiles and container digests.
3. **Version large data** with DVC, Git LFS, or an object store keyed by hash.
4. **Generate a campaign manifest automatically** in CI for every test run.
5. **Store results immutably** alongside the manifest.
6. **Introduce review rules** for oracles, thresholds, and environments.
7. **Add traceability** between requirements, tests, and results, then report coverage.
8. **Implement status accounting** dashboards and stale-result detection.
9. **Conduct periodic reproducibility drills**: rebuild an old campaign from its manifest and compare verdicts.
10. **Formalize baselines, audits, and tool qualification** as required by the applicable standard.

---

**Conclusion**

Configuration Management of V&V artifacts converts test outcomes from transient observations into defensible, reproducible evidence. The essential practices are unique identification of every input to a verdict, immutable baselines, controlled change of oracles and environments, machine-readable campaign manifests, integrity-protected result storage, and maintained traceability. In robotics, the configuration boundary extends to hardware, simulation, sensor data, and physical environment, and reproducibility is frequently statistical rather than exact. Rigor should scale with the risk and applicable standards.

**Related Topics**

- Requirements traceability tools and bidirectional traceability matrices
- Baseline management in DO-178C, ISO 26262, IEC 61508, and IEC 62304
- Tool qualification (DO-330, ISO 26262-8, IEC 61508 tool classification)
- Reproducible and hermetic builds (Bazel, Nix, reproducible-builds practices)
- Data and model versioning (DVC, MLflow, Git LFS, lakeFS)
- Software Bill of Materials (SBOM) and supply-chain integrity (SLSA, Sigstore)
- Flaky test detection and management
- Hardware-in-the-loop rig configuration management
- Simulation determinism and seed management
- Evidence archival, retention policy, and chain of custody
- Change Control Board (CCB) processes and impact analysis
- Assurance cases and safety case evidence management