## Compliance Evidence Generation in Regulated Releases


### Overview

**Compliance evidence** is the set of verifiable, attributable records showing that a specific software release was built, verified, reviewed, and approved according to a defined process and applicable standards. In regulated domains (medical robotics, industrial automation, automotive, aerospace, critical infrastructure), shipping a release means shipping the proof that the release is fit for purpose.

Traditionally, evidence was assembled manually before an audit: screenshots, spreadsheets, signed PDFs. This is slow, error-prone, and hard to reproduce. **Compliance evidence generation** in a CI/CD context treats evidence as a build artifact: produced automatically, bound to an exact source revision, tamper-evident, retained for a defined period, and retrievable on demand.

Core idea:

$$\text{Release} = \text{Binary} + \text{Evidence Bundle} + \text{Signed Approval Record}$$

A binary without its evidence bundle is not releasable in a regulated pipeline.

### Core Concepts

- **Evidence artifact**: a file or record produced by a pipeline step (test report, coverage report, SBOM, scan result, simulation log, approval record).
- **Control**: a requirement your process must satisfy (e.g., "all safety requirements have at least one passing verification test").
- **Traceability**: a navigable link chain from requirement → design → code → test → result → release.
- **Attestation**: a signed statement about an artifact (e.g., "this binary was built from commit X by workflow Y").
- **Provenance**: metadata describing how, where, and from what an artifact was built (SLSA provenance is a common format).
- **SBOM (Software Bill of Materials)**: a machine-readable inventory of components in a build (CycloneDX and SPDX are the dominant formats).
- **Release record**: the immutable summary tying together version, commit, evidence manifest, approvals, and deployment targets.
- **Audit trail**: a chronological, append-only record of who did what and when.
- **ALCOA+**: a data integrity principle set (Attributable, Legible, Contemporaneous, Original, Accurate, plus Complete, Consistent, Enduring, Available). It is widely used in life-sciences quality systems and is a useful checklist for evidence design.

### Regulatory and Standards Landscape

The table lists standards that commonly drive evidence requirements in robotics and automation. Specific obligations depend on device class, safety integrity level, jurisdiction, and the edition of the standard; always confirm against the current text with your quality/regulatory team.

| Domain | Standard / Regulation | Evidence themes |
| --- | --- | --- |
| Medical device software | IEC 62304, ISO 13485, ISO 14971 | Lifecycle records, risk management, verification records, release documentation, configuration management |
| Electronic records (US) | FDA 21 CFR Part 11 | Electronic signatures, audit trails, record integrity, access control |
| Industrial robots | ISO 10218-1/-2, ISO/TS 15066 (collaborative) | Safety function verification, validation records |
| Machinery safety controls | ISO 13849-1, IEC 62061 | Performance level / SIL verification, software safety lifecycle |
| General functional safety | IEC 61508 | Safety lifecycle documentation, tool qualification, verification coverage |
| Automotive | ISO 26262 | Work products per ASIL, traceability, coverage metrics |
| Aerospace | DO-178C | Objectives per DAL, structural coverage, trace data |
| Industrial cybersecurity | IEC 62443 | Secure development lifecycle evidence, vulnerability management |
| Security management / assurance | ISO/IEC 27001, SOC 2 | Change management, access reviews, SDLC controls |
| Supply chain | SLSA, NIST SSDF (SP 800-218) | Provenance, SBOM, build integrity |

### Evidence Taxonomy

| Evidence type | Produced by | Typical format | Answers the question |
| --- | --- | --- | --- |
| Requirements baseline | Requirements tool or repo (YAML/ReqIF) | YAML, ReqIF, JSON | What was the system required to do? |
| Code review record | VCS (pull request) | JSON export, signed commits | Who reviewed and approved each change? |
| Unit/integration test results | pytest, GoogleTest, Catch2, ctest | JUnit XML | Did automated tests pass? |
| Coverage report | gcov/lcov, coverage.py, llvm-cov | Cobertura XML, LCOV | How much code was exercised? |
| Static analysis | clang-tidy, cppcheck, Polyspace, SonarQube | SARIF | Does the code violate coding rules (e.g., MISRA)? |
| Simulation results | Gazebo, Isaac Sim, custom harness | JSON/CSV + logs | Does behavior hold in simulated scenarios? |
| Hardware-in-the-loop (HIL) results | HIL rig | JUnit XML, logs, rosbag/MCAP | Does behavior hold on real controller hardware? |
| SBOM | Syft, CycloneDX tooling | CycloneDX JSON, SPDX | What components are inside? |
| Vulnerability scan | Grype, Trivy, OSV-Scanner | SARIF, JSON | Are there known vulnerable components? |
| Build provenance | CI platform | in-toto/SLSA attestation | Where and how was this built? |
| Signature | Sigstore cosign, HSM-backed keys | Bundle / detached signature | Is this artifact authentic and unmodified? |
| Approval record | Protected CI environment, QA sign-off | JSON + e-signature | Who authorized the release? |
| Traceability matrix | Custom script | CSV/HTML/JSON | Is every requirement verified? |
| Release notes / known anomalies | Release manager | Markdown/PDF | What changed and what is known to be open? |

### Architecture

```mermaid
flowchart TD
    A[Tagged Commit] --> B[Build + Reproducibility Checks]
    B --> C[Unit / Integration Tests]
    B --> D[Static Analysis + Coding Standard]
    B --> E[SBOM + Vulnerability Scan]
    C --> F[Simulation Scenarios]
    F --> G[HIL Test Stage]
    C --> H[Traceability Matrix Generator]
    G --> H
    D --> I[Evidence Collector]
    E --> I
    H --> I
    G --> I
    I --> J[Manifest + Hashes]
    J --> K[Sign Bundle + Provenance Attestation]
    K --> L{Evidence Gate: all required items valid?}
    L -- No --> M[Block Release + Report Gaps]
    L -- Yes --> N[Manual Approval: QA / Safety Officer]
    N --> O[Publish Release + Retain Evidence in WORM Storage]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 220" width="760" height="220" role="img" aria-labelledby="t1">
<title id="t1">Evidence Bundle Composition (svg_diagram)</title>
<rect x="10" y="10" width="740" height="200" rx="10" fill="#f7f7fa" stroke="#444" stroke-width="1.5" />
<text x="380" y="34" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Release Evidence Bundle (svg_diagram)</text>
<rect x="30" y="55" width="150" height="55" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Test + Coverage</text>
<text x="105" y="97" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">JUnit XML, LCOV</text>
<rect x="205" y="55" width="150" height="55" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="280" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Static Analysis</text>
<text x="280" y="97" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">SARIF</text>
<rect x="380" y="55" width="150" height="55" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="455" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Supply Chain</text>
<text x="455" y="97" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">SBOM, vuln scan</text>
<rect x="555" y="55" width="175" height="55" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="642" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Simulation + HIL</text>
<text x="642" y="97" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">logs, MCAP, results</text>
<rect x="30" y="130" width="330" height="55" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="195" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">manifest.json (SHA-256 of every file + commit + run ID)</text>
<text x="195" y="172" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">+ traceability matrix + approvals</text>
<rect x="400" y="130" width="330" height="55" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="565" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Signature + Provenance Attestation</text>
<text x="565" y="172" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">stored in WORM / immutable storage</text>
</svg>

### Design Principles

1. **Automate by default.** Any evidence that can be generated by a pipeline step should be. Manual steps (e.g., safety officer review) are captured as structured, signed records rather than emails.
2. **Bind evidence to an immutable identity.** Every artifact references the Git commit SHA, tag, build ID, and the digest of the released binary or image. Mutable references (branch names, `latest`) are never sufficient.
3. **Make evidence tamper-evident.** Hash every file, list hashes in a manifest, and sign the manifest. Store it in storage that prevents deletion or overwrite during the retention period.
4. **Be reproducible.** An auditor, or you in three years, should be able to rebuild or re-verify. Pin toolchain versions, container digests, and dependency lock files, and record them.
5. **Fail closed.** If required evidence is missing, malformed, or fails validation, the release gate blocks. Never default to "warn".
6. **Separate duties.** The person who authored a change should not be the sole approver of its release. Enforce this with protected environments and required reviewers rather than convention.
7. **Capture negative evidence.** Failed runs, waived findings, and known anomalies are part of the record, including who waived them and why.
8. **Retain and retrieve.** Define retention (often tied to device or product lifetime plus a regulatory period) and test that you can actually retrieve and verify old bundles.

### Step-by-Step Implementation

#### Step 1: Machine-Readable Requirements with Stable IDs

Keep requirements in version control with stable identifiers so tests and code can reference them.

```yaml
# requirements/requirements.yaml
requirements:
  - id: REQ-SAFE-001
    title: Emergency stop halts all actuator motion within 100 ms
    safety_critical: true
    verification: [test, hil]
  - id: REQ-SAFE-002
    title: Joint velocity shall not exceed configured collaborative limit
    safety_critical: true
    verification: [test, simulation]
  - id: REQ-FUNC-010
    title: Pick-and-place cycle logs each grasp attempt
    safety_critical: false
    verification: [test]
```

#### Step 2: Tests That Emit Requirement Links

Using pytest's `record_property`, each test writes the requirement it verifies into the JUnit XML, so the link is part of the test result rather than a separate spreadsheet.

```python
# tests/test_estop.py
from robot_ctrl.safety import EStopController

def test_estop_halts_motion_within_limit(record_property):
    record_property("requirement", "REQ-SAFE-001")
    ctrl = EStopController(max_stop_latency_ms=100)
    latency_ms = ctrl.trigger_and_measure()
    record_property("measured_latency_ms", latency_ms)
    assert latency_ms <= 100

def test_velocity_clamped(record_property):
    record_property("requirement", "REQ-SAFE-002")
    ctrl = EStopController(max_stop_latency_ms=100)
    assert ctrl.clamp_velocity(5.0, limit=1.5) == 1.5
```

Run with:

```bash
pytest --junitxml=evidence/junit.xml \
       --cov=robot_ctrl --cov-report=xml:evidence/coverage.xml
```

For C++ with GoogleTest, the equivalent is `RecordProperty("requirement", "REQ-SAFE-001")` inside the test body, with `--gtest_output=xml:evidence/gtest.xml`.

#### Step 3: Traceability Matrix and Completeness Gate

Define requirement verification coverage as:

$$C_{req} = \frac{|R_{verified}|}{|R_{total}|} \times 100\%$$

where $R_{verified}$ is the set of requirements with at least one linked test that passed and no linked test that failed. For safety-critical requirements, a typical policy is the stricter gate $C_{req}^{safety} = 100\%$.

```python
#!/usr/bin/env python3
# tools/trace_matrix.py
import csv, json, sys
import xml.etree.ElementTree as ET
from pathlib import Path
import yaml  # PyYAML

def load_requirements(path):
    data = yaml.safe_load(Path(path).read_text())
    return {r["id"]: r for r in data["requirements"]}

def load_results(junit_path):
    results = {}
    root = ET.parse(junit_path).getroot()
    for tc in root.iter("testcase"):
        name = f'{tc.get("classname")}::{tc.get("name")}'
        if any(c.tag in ("failure", "error") for c in tc):
            status = "fail"
        elif any(c.tag == "skipped" for c in tc):
            status = "skip"
        else:
            status = "pass"
        for prop in tc.iter("property"):
            if prop.get("name") == "requirement":
                results.setdefault(prop.get("value"), []).append(
                    {"test": name, "status": status})
    return results

def main(req_path, junit_path, out_dir):
    reqs = load_requirements(req_path)
    results = load_results(junit_path)
    rows, unverified_safety, orphans = [], [], []

    for rid, req in reqs.items():
        tests = results.get(rid, [])
        has_fail = any(t["status"] == "fail" for t in tests)
        has_pass = any(t["status"] == "pass" for t in tests)
        verified = has_pass and not has_fail
        if req.get("safety_critical") and not verified:
            unverified_safety.append(rid)
        rows.append({
            "requirement": rid,
            "title": req["title"],
            "safety_critical": req.get("safety_critical", False),
            "tests": ";".join(f'{t["test"]}={t["status"]}' for t in tests),
            "verified": verified,
        })

    orphans = [rid for rid in results if rid not in reqs]  # tests citing unknown reqs

    out = Path(out_dir); out.mkdir(parents=True, exist_ok=True)
    with open(out / "traceability.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=rows[0].keys())
        w.writeheader(); w.writerows(rows)

    total = len(rows)
    verified_n = sum(r["verified"] for r in rows)
    summary = {
        "total_requirements": total,
        "verified": verified_n,
        "coverage_percent": round(100 * verified_n / total, 2) if total else 0.0,
        "unverified_safety_critical": unverified_safety,
        "orphan_requirement_references": orphans,
    }
    (out / "traceability_summary.json").write_text(json.dumps(summary, indent=2))
    print(json.dumps(summary, indent=2))

    if unverified_safety or orphans:
        sys.exit(1)  # fail closed

if __name__ == "__main__":
    main(*sys.argv[1:4])
```

#### Step 4: Static Analysis and Coding-Standard Evidence

Export results as SARIF so they are machine-readable and uploadable to platform security views.

```bash
# cppcheck with the MISRA add-on (the add-on requires rule texts supplied by the user, per its licensing)
cppcheck --enable=all --inconclusive \
         --addon=misra \
         --xml --xml-version=2 src/ 2> evidence/cppcheck.xml

# clang-tidy over a compilation database
run-clang-tidy -p build -export-fixes evidence/clang-tidy-fixes.yaml
```

Whichever analyzer you use, record the tool name and exact version in the manifest. Some standards require **tool qualification** or confidence arguments for tools whose output is used as verification evidence; the extent depends on the standard and the safety level.

#### Step 5: SBOM and Vulnerability Evidence

```bash
# Generate a CycloneDX SBOM from source and from the built container image
syft dir:. -o cyclonedx-json=evidence/sbom-source.cdx.json
syft ghcr.io/example/robot-ctrl@sha256:<digest> \
     -o cyclonedx-json=evidence/sbom-image.cdx.json

# Scan the SBOM for known vulnerabilities
grype sbom:evidence/sbom-image.cdx.json -o sarif > evidence/vulns.sarif
```

Vulnerability scans are time-sensitive: a scan that was clean at release time may not be clean later. Store the scan timestamp and vulnerability database version with the result. Findings you decide to accept must be recorded as signed **risk acceptance records** with an owner, rationale, and expiry.

#### Step 6: Simulation and HIL Evidence

For robotics, simulation and HIL runs are often the primary verification for behavior that unit tests cannot cover.

```bash
# Record a ROS 2 bag in MCAP format during the HIL scenario
ros2 bag record -s mcap -o evidence/hil/estop_scenario_001 \
    /joint_states /safety/estop /cmd_vel

# Hash the large recording; store the hash in the manifest even if the file
# itself lives in object storage referenced by URI
sha256sum evidence/hil/estop_scenario_001/*.mcap > evidence/hil/bag.sha256
```

Evidence for each scenario should include: scenario ID, linked requirement IDs, firmware/software version under test, HIL rig identifier and calibration status, start/end timestamps, pass/fail criteria, and measured values.

#### Step 7: Evidence Manifest

The manifest lists every evidence file with its SHA-256 hash and the context of the build.

```python
#!/usr/bin/env python3
# tools/build_manifest.py
import hashlib, json, os, sys
from datetime import datetime, timezone
from pathlib import Path

def sha256_file(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def main(evidence_dir, out_path):
    root = Path(evidence_dir)
    files = []
    for p in sorted(root.rglob("*")):
        if p.is_file() and p.name != "manifest.json":
            files.append({
                "path": p.relative_to(root).as_posix(),
                "sha256": sha256_file(p),
                "bytes": p.stat().st_size,
            })
    manifest = {
        "schema_version": "1.0",
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "repository": os.environ.get("GITHUB_REPOSITORY"),
        "commit": os.environ.get("GITHUB_SHA"),
        "ref": os.environ.get("GITHUB_REF"),
        "run_id": os.environ.get("GITHUB_RUN_ID"),
        "run_attempt": os.environ.get("GITHUB_RUN_ATTEMPT"),
        "toolchain": {
            "python": sys.version.split()[0],
            # add compiler, cppcheck, syft, grype versions here
        },
        "files": files,
    }
    Path(out_path).write_text(json.dumps(manifest, indent=2, sort_keys=True))

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

#### Step 8: Signing and Attestation

```bash
# Package the evidence deterministically (sorted names, fixed mtime/owner)
tar --sort=name --mtime='UTC 1970-01-01' --owner=0 --group=0 --numeric-owner \
    -czf evidence-v1.4.0.tar.gz -C evidence .

# Keyless signing with Sigstore cosign (uses the CI workload identity)
cosign sign-blob --yes --bundle evidence-v1.4.0.tar.gz.bundle \
    evidence-v1.4.0.tar.gz

# Attach the SBOM as an attestation on the released container image
cosign attest --yes --type cyclonedx \
    --predicate evidence/sbom-image.cdx.json \
    ghcr.io/example/robot-ctrl@sha256:<digest>
```

Verification, which an auditor or downstream consumer can run:

```bash
cosign verify-blob evidence-v1.4.0.tar.gz \
    --bundle evidence-v1.4.0.tar.gz.bundle \
    --certificate-identity-regexp '^https://github.com/example/robot-ctrl/.github/workflows/release.yml@refs/tags/v.*$' \
    --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Keyless signing relies on public Sigstore infrastructure. Organizations with air-gapped builds, long-term archival needs, or policies requiring controlled key custody often use HSM- or KMS-backed keys instead. Verify that your choice satisfies your own quality system's requirements for electronic signatures.

#### Step 9: Release Gate with Human Approval

Automation proves process adherence; some regulated releases additionally require a documented human decision. In GitHub Actions, a protected **environment** with required reviewers provides a pausable gate whose approver identity and timestamp are recorded by the platform.

#### Step 10: Immutable Retention

```bash
# Bucket must be created with Object Lock enabled
aws s3api create-bucket --bucket example-release-evidence \
    --object-lock-enabled-for-bucket

aws s3api put-object \
    --bucket example-release-evidence \
    --key "robot-ctrl/v1.4.0/evidence-v1.4.0.tar.gz" \
    --body evidence-v1.4.0.tar.gz \
    --object-lock-mode COMPLIANCE \
    --object-lock-retain-until-date "$RETAIN_UNTIL"   # ISO 8601, e.g. 10+ years out
```

In COMPLIANCE mode, the object version cannot be overwritten or deleted by any user, including the account root, until the retain-until date. Choose the mode and period deliberately, since they cannot be shortened later.

### End-to-End Pipeline Example (GitHub Actions)

```yaml
name: regulated-release

on:
  push:
    tags: ['v[0-9]+.[0-9]+.[0-9]+']

permissions:
  contents: read

jobs:
  verify:
    runs-on: ubuntu-24.04
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4          # pin to a full commit SHA in production
        with: { fetch-depth: 0 }

      - name: Install pinned toolchain
        run: pip install -r requirements.lock.txt

      - name: Tests with requirement links
        run: |
          mkdir -p evidence
          pytest --junitxml=evidence/junit.xml \
                 --cov=robot_ctrl --cov-report=xml:evidence/coverage.xml

      - name: Traceability gate
        run: python tools/trace_matrix.py requirements/requirements.yaml \
                  evidence/junit.xml evidence/trace

      - name: SBOM and vulnerability scan
        run: |
          syft dir:. -o cyclonedx-json=evidence/sbom-source.cdx.json
          grype sbom:evidence/sbom-source.cdx.json -o sarif > evidence/vulns.sarif

      - name: Upload evidence
        uses: actions/upload-artifact@v4
        with:
          name: evidence
          path: evidence/
          retention-days: 90

  hil:
    needs: verify
    runs-on: [self-hosted, hil-rig-01]     # runner attached to the hardware rig
    steps:
      - uses: actions/download-artifact@v4
        with: { name: evidence, path: evidence }
      - name: Run HIL scenarios
        run: ./hil/run_scenarios.sh --out evidence/hil
      - uses: actions/upload-artifact@v4
        with:
          name: evidence-hil
          path: evidence/hil/

  release:
    needs: [verify, hil]
    runs-on: ubuntu-24.04
    environment: production-release         # required reviewers configured here
    permissions:
      contents: write
      id-token: write                       # for keyless signing / attestation
      attestations: write
    steps:
      - uses: actions/checkout@v4
      - uses: actions/download-artifact@v4
        with: { pattern: evidence*, merge-multiple: true, path: evidence }

      - name: Build manifest
        run: python tools/build_manifest.py evidence evidence/manifest.json

      - name: Package evidence deterministically
        run: |
          tar --sort=name --mtime='UTC 1970-01-01' --owner=0 --group=0 \
              --numeric-owner -czf evidence-${GITHUB_REF_NAME}.tar.gz -C evidence .

      - name: Attest provenance
        uses: actions/attest-build-provenance@v2   # check current major version
        with:
          subject-path: evidence-${{ github.ref_name }}.tar.gz

      - name: Create release
        env:
          GH_TOKEN: ${{ github.token }}
        run: gh release create "$GITHUB_REF_NAME" evidence-${GITHUB_REF_NAME}.tar.gz \
                 --notes-file RELEASE_NOTES.md
```

Notes: action versions, runner labels, and flags change over time, so confirm against the current documentation of each tool. Self-hosted runners attached to hardware carry their own security risk and should be isolated and restricted to protected tags.

### Electronic Records and Signatures

Where regulations such as 21 CFR Part 11 apply, evidence systems typically need controls in these areas (the precise scope depends on your regulatory determination):

- **Unique user identification**: no shared accounts; CI service identities are traceable to the workflow and the human who triggered or approved it.
- **Audit trails**: time-stamped, computer-generated, not editable by users, and retained as long as the record.
- **Signature manifestation**: a signed record shows the signer's printed name, date/time, and the meaning of the signature (e.g., "approved for release").
- **Signature/record linking**: signatures cannot be excised or copied to falsify another record. Cryptographic binding of an approval to the manifest hash supports this.
- **System validation**: the evidence-producing system itself (pipeline, storage) may need documented validation.

[Inference] Protected-environment approvals plus signed manifests can support these controls, but whether a given configuration satisfies a regulator is determined by your quality system and its validation, not by the tooling alone.

### Robotics-Specific Considerations

- **Hardware/software version coupling**: evidence must record the controller firmware, sensor firmware, calibration data version, and robot model configuration. A passing test on one hardware revision is not automatically evidence for another.
- **Non-determinism**: simulation and HIL runs can be non-deterministic. Record random seeds, simulator version, scenario files, and tolerances, and define pass criteria statistically where appropriate (e.g., "100 of 100 runs stop within the limit").
- **Safety function evidence**: for safety functions, capture measured response times and margins rather than only boolean pass/fail, since these support performance-level or SIL arguments.
- **Large data**: sensor logs can be gigabytes. Store them in object storage and keep hash, size, and URI in the manifest.
- **Configuration as evidence**: parameter files (speed limits, workspace boundaries, zone definitions) deployed with the release are safety-relevant and belong in the signed bundle.
- **Field updates (OTA)**: the update client should verify signatures and provenance before applying a release, and log the result so field evidence closes the loop.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Evidence stored only as ephemeral CI artifacts | Lost when retention expires | Export to immutable, long-term storage |
| Evidence not tied to a commit/digest | Cannot prove which binary it covers | Include SHA and image digest in manifest; sign it |
| Tests run on a different build than the shipped binary | Verification gap | Test and ship the same artifact digest |
| Waived findings with no record | Unexplained gaps at audit | Signed, expiring risk acceptance records |
| Flaky tests re-run until green | Misleading pass records | Preserve every attempt; investigate flakes |
| Mutable action/dependency references | Non-reproducible builds | Pin by digest or SHA; use lock files |
| Single person authors and approves | Violates separation of duties | Required reviewers; branch protection |
| Evidence generated only at release time | Late discovery of gaps | Run the evidence pipeline on every merge, and gate only at release |
| Never test retrieval | Audit-day surprises | Periodic restore-and-verify drills |

### Audit Readiness Playbook

1. **Define the evidence checklist per release type** (e.g., major, patch, hotfix). Hotfixes in regulated settings still need evidence, often with a documented reduced scope and rationale.
2. **Provide a one-command verifier** that checks signatures, recomputes hashes against the manifest, and re-validates the traceability summary.
3. **Maintain an index** mapping version → bundle location → approvers → deployment dates.
4. **Rehearse an audit**: pick a random past release and reconstruct its requirements, tests, approvals, and artifacts using only retained records.
5. **Track process changes**: changes to the pipeline itself are changes to your quality system and should go through change control with their own review records.

A minimal verifier skeleton:

```bash
#!/usr/bin/env bash
set -euo pipefail
BUNDLE="$1"            # evidence-vX.Y.Z.tar.gz
SIG_BUNDLE="$2"        # evidence-vX.Y.Z.tar.gz.bundle
WORK=$(mktemp -d)

cosign verify-blob "$BUNDLE" --bundle "$SIG_BUNDLE" \
  --certificate-identity-regexp "$EXPECTED_IDENTITY_REGEX" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com

tar -xzf "$BUNDLE" -C "$WORK"
python3 - "$WORK" <<'PY'
import hashlib, json, sys
from pathlib import Path
root = Path(sys.argv[1])
manifest = json.loads((root / "manifest.json").read_text())
bad = []
for f in manifest["files"]:
    digest = hashlib.sha256((root / f["path"]).read_bytes()).hexdigest()
    if digest != f["sha256"]:
        bad.append(f["path"])
if bad:
    sys.exit(f"HASH MISMATCH: {bad}")
print("manifest verified:", len(manifest["files"]), "files")
PY
```

### Key Points

- Evidence is a first-class build output: generated automatically, bound to a commit and artifact digest, hashed, signed, and retained immutably.
- Traceability (requirement → test → result) is most reliable when the link is emitted by the test itself and checked by a failing-closed gate.
- Provenance, SBOMs, and signatures prove how and from what a release was built; test, analysis, simulation, and HIL records prove that it behaves as required.
- Human approvals are captured as structured, attributable records enforced by the platform, not by convention.
- Record negative results, waivers, and known anomalies along with passes.
- Standards and regulators set the obligations; tooling only helps you meet them. Confirm interpretations with your quality and regulatory specialists, since requirements vary by jurisdiction, product class, and standard edition.

### Related Topics

**Related Topics**

- Software Bill of Materials formats (CycloneDX vs SPDX) and VEX documents
- SLSA levels and in-toto attestation layouts
- Sigstore internals (Fulcio, Rekor transparency log) and key custody alternatives
- Requirements management and ReqIF interchange
- MISRA C/C++ compliance workflows and tool qualification
- Hardware-in-the-loop CI infrastructure and runner security
- ROS 2 bag/MCAP recording and replay for verification
- Software of Unknown Provenance (SOUP) management under IEC 62304
- Risk management files (ISO 14971) and their linkage to verification evidence
- Change control and configuration management in quality systems
- Secure OTA update verification for deployed robots
- Evidence retention policies and WORM storage options