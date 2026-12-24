## Version Control for PLC Projects and Model Based Artifacts


Programmable Logic Controller (PLC) projects and model-based artifacts (Simulink models, Modelica models, SysML/UML models, CAD and electrical schematics, HMI/SCADA configurations, digital twins) differ from ordinary source code in one important way: they are frequently stored as **proprietary, binary, or machine-generated files** that Git cannot diff, merge, or review meaningfully by default. Applying version control to these artifacts requires converting them to text-based exchange formats, structuring repositories around vendor tooling, adding custom diff and merge drivers, locking binaries that cannot be merged, and building release traceability that ties a specific controller program to a specific machine. In robotics and automation, this discipline directly affects safety and uptime: a controller running an unknown program revision on a production cell is an audit, safety, and reproducibility failure.

### 1. Why These Artifacts Are Hard to Version

| Challenge | Description | Consequence for Git |
| --- | --- | --- |
| Proprietary binary project formats | Many vendor IDEs store projects in binary or compressed containers (for example archives of XML and binary blobs) | Diffs are unreadable; merges corrupt files |
| Machine-generated XML | IDE exports include GUIDs, timestamps, and reordered nodes | Noisy diffs even when logic is unchanged |
| Embedded compiled state | Projects may bundle compiled code, online-change data, or cached libraries | Large, non-deterministic commits |
| Hardware configuration coupled to logic | Rack layout, I/O mapping, and network settings live beside the program | One change touches many unrelated regions |
| Vendor licensing and tooling lock-in | Specific IDE versions are needed to open a project | Old revisions may not open with new tools |
| Live controller state | The running program on the device may differ from the repository | Repository is not the source of truth unless enforced |
| Graphical languages | Ladder (LD), Function Block Diagram (FBD), and Sequential Function Chart (SFC) are visual | Text diff shows serialization, not intent |
| Large binary models | Simulink `.slx`, CAD assemblies, and simulation scenes are large | Repository bloat, slow clones |

**Key Points**

- The core strategy is to **version a text-based representation** wherever the tool supports it, and to **lock and store** binaries where it does not.
- The repository must be the authoritative source, and the controller's running program must be verifiable against it.
- Tool support varies significantly by vendor, product line, and IDE version; verify every claim in this reference against the documentation for the specific tooling in use.

### 2. Artifact Categories and Storage Strategy

| Artifact | Typical format | Text-diffable? | Recommended strategy |
| --- | --- | --- | --- |
| IEC 61131-3 Structured Text (ST) | Plain text or XML wrapper | Often yes | Version directly; use text diff |
| Ladder, FBD, SFC | XML (PLCopen XML) or proprietary | Partly | Export to PLCopen XML; normalize before commit |
| Vendor project archive | Binary or zipped container | No | Store as LFS artifact; lock; also export text form |
| Function block libraries | Library files (binary or XML) | Varies | Version as separately released packages |
| I/O and hardware configuration | XML or proprietary | Varies | Export to text where supported; keep in own directory |
| HMI / SCADA screens | XML, JSON, or binary | Varies | Text export where available; otherwise lock |
| Simulink models | `.slx` (zip of XML) or `.mdl` (text) | `.slx` no, `.mdl` yes | Use vendor diff/merge tooling; consider text-based save formats |
| Modelica models | `.mo` text | Yes | Version directly |
| SysML / UML models | XMI, or tool-specific repository | Partly | Export XMI; use model-aware merge tooling |
| CAD / PCB / schematics | Binary or vendor-specific | No | LFS or PDM system; lock; export neutral formats for review |
| Robot programs (vendor languages) | Text (many vendors) or binary backups | Often text | Version text programs; treat binary backups as artifacts |
| ROS / URDF / launch files | Text (XML, YAML, Python) | Yes | Version directly |
| Digital twin / simulation scenes | Binary or large text | Varies | LFS plus scene description in text |
| Compiled binaries and firmware images | Binary | No | Do not commit; store in an artifact registry with checksums |

### 3. Repository Architecture

#### 3.1 Suggested Layout

```text
cell-a-controller/
├── README.md
├── CODEOWNERS
├── .gitattributes
├── .gitignore
├── plc/
│   ├── src/                       # text sources (ST, PLCopen XML exports)
│   │   ├── programs/
│   │   ├── function_blocks/
│   │   ├── data_types/
│   │   └── global_variables/
│   ├── hardware/                  # I/O topology, network config exports
│   ├── libraries/                 # pinned library versions (manifests or files)
│   ├── project/                   # native vendor project files (LFS or locked)
│   └── tests/                     # unit and simulation test definitions
├── hmi/
│   ├── screens/
│   └── alarms/
├── models/
│   ├── simulink/
│   ├── modelica/
│   └── sysml/
├── mechanical/                    # CAD exports (neutral formats), BOMs
├── electrical/                    # schematics exports (PDF, neutral netlists)
├── docs/
│   ├── io-list.csv                # I/O list as text
│   ├── safety-requirements.md
│   └── cause-and-effect.csv
├── tools/
│   ├── normalize_xml.py
│   ├── export_project.ps1
│   └── verify_deployed.py
└── releases/
    └── manifest.yaml
```

**Note:** Directory naming is illustrative. Vendor tools may require specific folder structures; place these under `project/` and keep them isolated so vendor-imposed layout does not pollute the rest of the repository.

#### 3.2 Repository Granularity

| Model | Description | Suits |
| --- | --- | --- |
| One repo per machine or cell | All artifacts for a specific deployment | Bespoke automation lines |
| One repo per reusable component | Libraries and function blocks released independently | Standardized function block libraries |
| Monorepo for a product family | Shared libraries plus per-variant directories | Product lines with many variants |
| Split by discipline | Separate repos for PLC, HMI, mechanical, electrical | Large organizations with distinct teams |

Reusable function block libraries should be their own repositories with independent Semantic Versioning, consumed by machine projects at pinned versions. Machine projects record exact library versions in a manifest.

### 4. Configuring Git for Non-Text Artifacts

#### 4.1 `.gitattributes`

```gitattributes
# Text sources: normalize line endings for cross-platform teams
*.st            text eol=lf diff
*.xml           text eol=lf
*.csv           text eol=lf
*.md            text eol=lf
*.yaml          text eol=lf

# PLCopen XML: use a custom diff driver (defined in git config)
plc/src/**/*.xml diff=plcxml

# Vendor native project files: treat as binary, track with LFS, require lock
plc/project/**       filter=lfs diff=lfs merge=lfs -text lockable
*.slx                filter=lfs diff=lfs merge=lfs -text lockable
*.sldprt             filter=lfs diff=lfs merge=lfs -text lockable
*.sldasm             filter=lfs diff=lfs merge=lfs -text lockable
*.dwg                filter=lfs diff=lfs merge=lfs -text lockable

# Never attempt text merges on these
*.zap*               binary
*.bak                binary
```

**Key Points**

- `-text` prevents Git from altering line endings in binary-like files.
- `lockable` marks files so Git LFS makes them read-only until a lock is acquired.
- The `merge=lfs` attribute applies to LFS files and does not make binary merges possible; it signals that the file is managed by LFS.
- Avoid a blanket `* text=auto` for repositories containing vendor files, because heuristics may misclassify some formats.

#### 4.2 Git LFS Setup and File Locking

```bash
# Install and initialize LFS
git lfs install

# Track patterns (writes to .gitattributes)
git lfs track "plc/project/**"
git lfs track "*.slx"

# Commit the attributes file first
git add .gitattributes
git commit -m "chore: track vendor binaries with Git LFS"

# Lock a file before editing (prevents concurrent edits on the server side)
git lfs lock plc/project/cell_a.project

# List locks
git lfs locks

# Release the lock after pushing your change
git lfs unlock plc/project/cell_a.project
```

**Output**

```text
Locked plc/project/cell_a.project
ID  Path                        Owner   Locked at
42  plc/project/cell_a.project  alice   2026-09-29T09:14:00Z
```

**Note:** Lock support requires a hosting platform and server that implement the LFS locking API. Verify locking support on the chosen platform and plan tier. Locks are advisory across teams unless the `lockable` attribute is set, which makes unlocked files read-only locally.

#### 4.3 Custom Diff Drivers for Readable Diffs

Git can run a conversion filter before diffing (`textconv`), allowing binary or noisy files to be compared as normalized text.

```bash
# Define a textconv driver that normalizes PLCopen XML
git config diff.plcxml.textconv "python tools/normalize_xml.py"
git config diff.plcxml.cachetextconv true
```

```python
#!/usr/bin/env python3
# tools/normalize_xml.py
"""Normalize PLCopen XML so diffs show logic changes, not serialization noise."""
import sys
import xml.etree.ElementTree as ET

VOLATILE_ATTRS = {"creationDateTime", "modificationDateTime", "localId_generated"}

def strip_volatile(elem: ET.Element) -> None:
    for attr in list(elem.attrib):
        if attr in VOLATILE_ATTRS:
            del elem.attrib[attr]
    for child in elem:
        strip_volatile(child)

def main(path: str) -> None:
    tree = ET.parse(path)
    root = tree.getroot()
    strip_volatile(root)
    ET.indent(tree, space="  ")
    tree.write(sys.stdout.buffer, encoding="utf-8", xml_declaration=True)

if __name__ == "__main__":
    main(sys.argv[1])
```

Because `git diff` invokes `textconv` with the path of a temporary file, the script above accepts a file path argument. Which attributes are volatile is vendor-specific; inspect real exports to decide what to strip. Stripping attributes only affects the **displayed diff**; it does not alter the committed content.

For Simulink, MATLAB provides its own comparison and merge tools (`visdiff`, `slxmlcomp`, and a merge tool) that can be registered as external diff and merge tools. Availability depends on the installed MATLAB release and toolboxes.

```bash
# Example: register a custom external diff for .slx files (script wraps the MATLAB tool)
git config diff.slx.command "matlab -batch \"visdiff('$LOCAL','$REMOTE')\""
```

**Note:** The command above is a sketch. Argument passing between Git and MATLAB, and quoting on your platform, must be tested; many teams wrap this in a script.

### 5. Normalizing and Exporting Projects to Text

#### 5.1 The Export-Normalize-Commit Pattern

```mermaid
flowchart LR
    A[Engineer edits project in vendor IDE] --> B[Export to text form: ST / PLCopen XML / library manifests]
    B --> C[Normalize: strip timestamps, sort nodes, fix line endings]
    C --> D[Commit text sources]
    D --> E[Also commit or lock native project via LFS]
    E --> F[CI validates: rebuilds project from text and compares]
    F --> G{Round trip consistent?}
    G -- Yes --> H[Merge allowed]
    G -- No --> I[Fix export or normalization]
```

**Key Points**

- Vendors differ on whether they support scripted export and import. Some IDEs expose a scripting API or command-line interface for headless export; others require manual export through the GUI. [Unverified: capabilities differ per vendor and IDE version; confirm in vendor documentation.]
- Round-trip fidelity (export, then import, producing an identical project) must be tested; lossy exports create a false sense of safety.
- Decide which representation is authoritative: the text form (preferred when import is reliable) or the native binary (when text export is lossy).

#### 5.2 Automating Export with a Wrapper Script

```bash
#!/usr/bin/env bash
# tools/export_project.sh  (skeleton: replace the vendor CLI call with your tool)
set -euo pipefail

PROJECT="plc/project/cell_a.project"
OUT="plc/src"

# 1. Headless export via the vendor's scripting interface (tool-specific)
vendor-ide-cli --project "$PROJECT" --export-plcopen "$OUT/export.xml"

# 2. Normalize the exported XML in place
python tools/normalize_xml.py "$OUT/export.xml" > "$OUT/export.normalized.xml"
mv "$OUT/export.normalized.xml" "$OUT/export.xml"

# 3. Show what changed
git status --short "$OUT"
```

`vendor-ide-cli` is a placeholder. The real command, flags, and licensing requirements depend entirely on the product.

### 6. Branching, Merging, and Collaboration

#### 6.1 Branching Rules for Non-Mergeable Files

Where a file cannot be merged automatically, concurrent branches editing it inevitably conflict. Adopt process rules that avoid the conflict:

| Approach | Description | Trade-off |
| --- | --- | --- |
| Exclusive lock per file | One engineer edits a binary project at a time | Serializes work; requires discipline |
| Decompose the project | Split logic into many small files or libraries so engineers touch different files | Requires tool support for multi-file projects |
| Text-first authoring | Write logic in Structured Text or use text-based formats | Less visual; may require retraining |
| Short-lived branches | Reduce divergence window | Needs frequent integration |
| Hot-spot ownership | `CODEOWNERS` assigns each file or library to a team | Adds review routing but not conflict resolution |
| Manual reconciliation with vendor compare tool | Use the IDE's built-in project compare and merge feature | Depends on vendor tool quality |

#### 6.2 Resolving a Binary Conflict

```bash
# During a merge, keep one side entirely for a binary file
git checkout --ours   plc/project/cell_a.project     # keep the current branch version
git checkout --theirs plc/project/cell_a.project     # take the incoming version
git add plc/project/cell_a.project

# Then reapply the other side's logic changes manually in the IDE, guided by text exports
```

In practice, resolve by choosing the more complete side, then re-applying the other side's changes manually using the normalized text diff as a guide, and finally re-exporting and committing.

#### 6.3 Pull Request Review for Graphical Logic

Reviewers cannot inspect ladder rungs from raw XML. Improve reviewability:

- Attach **rendered images or PDFs** of changed networks or screens generated in CI.
- Include a **change description** stating affected I/O, interlocks, and safety functions.
- Use **checklists** covering interlocks, timers, setpoint ranges, and emergency stop behavior.
- Require **simulation evidence** (test logs, recorded traces) for logic changes.
- Assign **safety-function files** to a safety reviewer through `CODEOWNERS`.

```markdown
### PLC Change Checklist
- [ ] I/O list updated (`docs/io-list.csv`) and consistent with hardware config
- [ ] No safety-rated logic modified, or safety reviewer assigned
- [ ] Emergency stop and interlock behavior unchanged, or change justified below
- [ ] Setpoints and limits within documented ranges
- [ ] Tested in simulation or virtual commissioning (log attached)
- [ ] Tested on hardware bench (if applicable; state test rig)
- [ ] Rollback procedure documented
- [ ] Library versions unchanged, or bump recorded in `releases/manifest.yaml`
```

### 7. Versioning Strategy and Traceability

#### 7.1 Versions Across Layers

A deployed controller has several independent version identities:

| Layer | Example identifier | Where recorded |
| --- | --- | --- |
| Machine software release | `cell-a/v3.2.0` | Git tag |
| Function block library | `motion-lib 2.1.4` | Library manifest |
| Controller firmware | `FW 5.30` | Hardware inventory / release manifest |
| IDE / toolchain | `IDE 2024.2 build 1234` | Release manifest |
| HMI application | `hmi 1.9.0` | Tag and manifest |
| Model (Simulink/Modelica) | `plant-model 0.8.0` | Tag and manifest |
| Configuration / recipe set | `recipes 2026-09-15` | Tag or dated snapshot |

Use **annotated Git tags** per deployable release, following a documented scheme. Semantic Versioning (a convention where MAJOR signals incompatible changes, MINOR compatible additions, and PATCH compatible fixes) suits libraries. For machine-level releases, many teams use a hybrid such as `MAJOR.MINOR.PATCH` for the software plus a separate deployment or build identifier.

```bash
git tag -a cell-a/v3.2.0 -m "Cell A release 3.2.0: new palletizing sequence; FW 5.30; IDE 2024.2"
git push origin cell-a/v3.2.0
```

#### 7.2 Release Manifest

A machine-readable manifest ties everything together and is committed with the release.

```yaml
# releases/manifest.yaml
release: cell-a/v3.2.0
date: 2026-09-29
git_commit: 9fceb02c1d7e...
controller:
  model: "vendor-model-x"
  firmware: "5.30"
  program_checksum: "sha256:3b1f..."      # checksum of the compiled download package
toolchain:
  ide: "vendor-ide 2024.2"
  compiler: "1.14.3"
libraries:
  motion-lib: "2.1.4"
  safety-lib: "1.0.2"
hmi:
  version: "1.9.0"
  checksum: "sha256:a77c..."
models:
  plant-model: "0.8.0"
approvals:
  software_review: "alice"
  safety_review: "bob"
  test_report: "docs/test-reports/cell-a-3.2.0.pdf"
```

#### 7.3 Build Reproducibility

A build should be reproducible: the same commit and toolchain produce the same deployable package.

- Pin the **exact IDE and compiler versions**; store installers or container/VM images with checksums where licensing permits.
- Automate builds on a dedicated **build agent** with the IDE installed (vendor headless build modes are tool-specific).
- Record checksums of generated artifacts in the manifest.
- Keep compiled outputs **out of Git**; store them in an artifact registry or release attachment, linked from the tag.

### 8. Continuous Integration for Automation Projects

#### 8.1 Pipeline Stages

```mermaid
flowchart TD
    A[Push or pull request] --> B[Static checks: XML well-formed, naming rules, I/O list consistency]
    B --> C[Rebuild project from sources on build agent]
    C --> D[Unit tests: function blocks in simulator]
    D --> E[Simulation / virtual commissioning tests]
    E --> F{Pass?}
    F -- No --> X[Block merge]
    F -- Yes --> G[Generate review artifacts: diagrams, reports]
    G --> H[Merge to protected branch]
    H --> I[Tag release, build deployable package, record checksums]
    I --> J[Manual approval gate]
    J --> K[Deploy to test bench, then production]
```

#### 8.2 Example Workflow Using a Self-Hosted Runner

```yaml
name: plc-ci

on:
  pull_request:
  push:
    branches: [main]
    tags: ["cell-a/v*"]

permissions:
  contents: read

jobs:
  validate:
    runs-on: [self-hosted, plc-build]     # machine with vendor IDE installed
    steps:
      - uses: actions/checkout@v4
        with:
          lfs: true

      - name: Check XML well-formedness
        run: python tools/check_xml.py plc/src

      - name: Check I/O list consistency
        run: python tools/check_io_list.py docs/io-list.csv plc/hardware

      - name: Build project headless
        run: ./tools/build_project.sh          # vendor-specific wrapper

      - name: Run function block unit tests
        run: ./tools/run_fb_tests.sh

      - name: Simulation regression
        run: ./tools/run_sim_suite.sh

      - name: Upload test reports
        uses: actions/upload-artifact@v4
        with:
          name: test-reports
          path: reports/
```

**Note:** Self-hosted runners that execute pull request code carry security risks. Restrict them to trusted branches or require maintainer approval before running fork or external contributions, isolate them from production networks, and avoid giving them credentials for live controllers.

#### 8.3 Static Checks Worth Automating

- Well-formed XML and schema validation against the PLCopen XML schema where applicable.
- Naming conventions for tags, function blocks, and data types.
- Duplicate or unmapped I/O addresses.
- Consistency between the I/O list, hardware configuration, and program variables.
- Detection of forced values or debug flags left enabled.
- Detection of hard-coded IP addresses, passwords, or license keys.
- Verification that library versions match the manifest.

### 9. Deployment and Drift Detection

The repository is only authoritative if the deployed controller matches it.

| Practice | Description |
| --- | --- |
| Controlled deployment | Deploy only from CI-built, tagged packages; restrict who can download to controllers |
| Program identification | Embed the release identifier and commit hash as a readable controller variable |
| Drift detection | Periodically compare controller program checksum or version with the manifest |
| Online change discipline | If online edits are allowed, require the same change to be committed and released afterward |
| Backups | Schedule controller backups to a secured store; treat them as artifacts, not sources |
| Rollback | Keep previous release packages and the procedure to restore them |

```python
#!/usr/bin/env python3
# tools/verify_deployed.py  (illustrative)
"""Compare deployed controller identity against the release manifest."""
import sys
import yaml

def read_controller_identity(host: str) -> dict:
    # Replace with the vendor protocol client (for example OPC UA read of a version node)
    raise NotImplementedError

def main(manifest_path: str, host: str) -> int:
    manifest = yaml.safe_load(open(manifest_path, encoding="utf-8"))
    deployed = read_controller_identity(host)
    expected = manifest["controller"]["program_checksum"]
    if deployed.get("program_checksum") != expected:
        print(f"DRIFT: {host} runs {deployed.get('program_checksum')}, expected {expected}",
              file=sys.stderr)
        return 1
    print(f"OK: {host} matches {manifest['release']}")
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

An OPC UA read (or the vendor's diagnostic interface) can expose a version node populated at build time. The exact mechanism depends on the controller and protocol.

### 10. Model-Based Design Artifacts

#### 10.1 Simulink and Similar Graphical Models

| Practice | Rationale |
| --- | --- |
| Use project files (`.prj`) and a defined folder structure | Keeps dependencies discoverable |
| Prefer a diff-friendly save format when the release supports it | Reduces binary opacity [Unverified: format options depend on MATLAB release] |
| Use Model Reference and libraries to split large models | Smaller units mean fewer conflicts |
| Keep generated code out of version control, or version it deliberately | Generated code is reproducible from model and toolchain |
| Store model configuration (solver, data dictionaries) as text where possible | Data dictionaries and scripts are diffable |
| Version test harnesses and test vectors with the model | Enables regression testing |
| Record toolchain versions | Code generation output varies with tool version |

Generated code from model-based design may need to be kept under configuration control for certification, in which case commit it in a separate directory with a header that states the model version and generator version, and never edit it by hand.

#### 10.2 Modelica

Modelica sources are plain text, so standard Git diffs, merges, and reviews work. Version libraries with SemVer, use the `uses` annotation to declare library dependencies and versions, and test with a library-provided regression suite.

```modelica
within Cell.Models;
model Conveyor "Belt conveyor with speed control"
  extends Modelica.Blocks.Icons.Block;
  parameter Modelica.Units.SI.Velocity vMax = 1.5 "Maximum belt speed";
  // ...
annotation(uses(Modelica(version="4.0.0")));
end Conveyor;
```

#### 10.3 SysML, UML, and Systems Models

- Systems models are often stored in a tool-specific repository, and many tools offer their own versioning or integration with Git.
- Export to **XMI** or the tool's textual serialization for archiving and comparison.
- Prefer tools with model-aware diff and merge that understand element identity rather than lines of text.
- Textual modeling notations (for example SysML v2 textual syntax) are diffable in plain Git [Unverified: tool and standard maturity vary; confirm current support].
- Name and version **baselines** (tagged snapshots of the whole model) for design reviews and certification evidence.

#### 10.4 CAD, Electrical, and Mechanical Artifacts

- Many engineering organizations manage CAD with a Product Data Management (PDM) or Product Lifecycle Management (PLM) system rather than Git.
- If Git is used, store native CAD via LFS with locking, and commit **neutral-format exports** (STEP, PDF drawings, netlists, BOM CSV) that reviewers can inspect.
- Link the PDM revision identifier to the Git tag in the release manifest so mechanical, electrical, and software revisions are traceable together.

#### 10.5 URDF, Launch Files, and Simulation Scenes

Text formats (URDF, SDF, YAML, launch scripts) diff normally. Large meshes (`.stl`, `.dae`, `.obj`) belong in LFS or a package registry. Xacro sources are preferable to generated URDF, which should be treated as a build product.

### 11. Safety, Compliance, and Audit Considerations

**Key Points**

- Functional safety standards and regulated industries impose configuration management and traceability requirements on safety-related software. Exact obligations depend on the applicable standard, safety integrity level, and jurisdiction; this reference does not substitute for determining them. Confirm with your safety engineer and applicable standards.
- Separate **safety program** artifacts from standard control logic where the platform supports it, restrict who can modify them, and require independent review.
- Retain **evidence**: signed tags, review records, test reports, and checksums linked from the release manifest.
- Use **branch protection**, required reviews, and signed commits so history is attributable.
- Restrict **who can deploy** to controllers and log every download.
- Keep access to controller credentials, license dongles, and engineering workstations governed by least-privilege policies.
- Treat controller backups and project files as **sensitive** because they can reveal process logic, network layout, and credentials.

### 12. Security Considerations

| Concern | Guidance |
| --- | --- |
| Credentials in projects | Controller passwords, OPC UA keys, and VPN configs may be embedded in project files; scan and externalize them |
| Tampered projects | Sign release tags and package checksums; verify before download to the controller |
| Network exposure of build agents | Isolate build and engineering networks from production control networks |
| Remote access | Use VPN with MFA; log sessions |
| License files and dongle data | Do not commit license keys; store in a secrets system |
| Malicious external contributions | Treat external PRs as untrusted; do not run vendor tooling on them with privileged access |
| IP protection | Vendor projects may contain proprietary logic; use private repositories and restrict forks |

### 13. Common Problems and Solutions

| Problem | Cause | Resolution |
| --- | --- | --- |
| Huge, noisy diffs on every export | Timestamps and GUIDs regenerate | Normalize export; textconv driver for display |
| Repository size explosion | Binary project files committed repeatedly | Move to LFS; prune history with care; exclude build outputs |
| Binary merge conflict | Two engineers edited the same project | Lock before edit; decompose; manual reapply |
| Project will not open years later | IDE version no longer available | Archive installers and license terms; record toolchain in manifest |
| Repository differs from running controller | Online changes not committed | Drift detection; policy requiring commit after online change |
| Exported text does not re-import identically | Lossy export | Test round trip; keep native project as authoritative |
| Line ending corruption | Windows and Linux editors differ | `.gitattributes` with `eol=lf` for text sources |
| Accidental commit of compiled output or backups | Missing ignore rules | `.gitignore` for build outputs, `*.bak`, and temp caches |
| Locks left held by absent engineer | Forgotten unlock | Admin force-unlock (`git lfs unlock --force`) under policy |
| Reviewers cannot judge ladder changes | No visual representation | CI-generated diagrams, checklists, and simulation evidence |
| Library update breaks a machine | Unpinned library versions | Pin versions in manifest; test upgrades in simulation |

### 14. Adoption Strategy

1. **Inventory artifacts.** List every file type, its tool, and whether a text export exists.
2. **Choose the authoritative form** for each artifact (text export or native binary).
3. **Establish repository structure**, `.gitattributes`, and LFS with locking.
4. **Automate export and normalization**, and verify round-trip fidelity.
5. **Add CI** with validation, headless build, and simulation tests as far as tooling allows.
6. **Define review practices**: checklists, rendered diffs, safety reviewer routing.
7. **Introduce release manifests and tagging**, then drift detection on deployed controllers.
8. **Train the team** on locking discipline and the export workflow; document the procedure in the repository.
9. **Iterate**: measure conflict frequency and review latency, and refine decomposition and tooling.

### 15. Worked Example: Bringing a Palletizing Cell Under Version Control

**Scenario:** A palletizing cell has a PLC project in a vendor IDE (native binary archive), a set of function block libraries, an HMI project, a Simulink plant model, and a robot program. The team of four engineers keeps overwriting each other's changes and cannot say which program version is running on the machine.

**Step 1 – Create the repository and attributes.**

```bash
git init palletizing-cell && cd palletizing-cell
git lfs install
mkdir -p plc/{src,hardware,libraries,project,tests} hmi models/simulink docs tools releases
cat > .gitattributes <<'EOF'
*.st text eol=lf
*.xml text eol=lf
*.csv text eol=lf
*.yaml text eol=lf
plc/src/**/*.xml diff=plcxml
plc/project/** filter=lfs diff=lfs merge=lfs -text lockable
*.slx filter=lfs diff=lfs merge=lfs -text lockable
EOF
git config diff.plcxml.textconv "python tools/normalize_xml.py"
git add .gitattributes
git commit -m "chore: initialize repository attributes and LFS tracking"
```

**Step 2 – Import the current controller project as the baseline.** Export the project to text through the IDE, normalize the export, copy the native project into `plc/project/`, and commit both.

```bash
python tools/normalize_xml.py plc/src/export.xml > plc/src/export.normalized.xml
mv plc/src/export.normalized.xml plc/src/export.xml
git add plc/ hmi/ models/ docs/
git commit -m "feat: import baseline of cell A as found on controller"
git tag -a baseline/as-found -m "As-found baseline uploaded from controller on commissioning date"
```

Recording the **as-found** state first documents what was actually running before any change.

**Step 3 – Establish ownership and protection.**

```text
# .github/CODEOWNERS
*                        @org/automation-team
/plc/src/safety/         @org/safety-team
/plc/project/            @org/automation-leads
/docs/io-list.csv        @org/automation-team @org/electrical-team
```

Enable branch protection on `main` requiring reviews, Code Owners approval, and passing CI.

**Step 4 – Adopt the locking rule.**

```bash
git lfs lock plc/project/palletizing.project
# ... edit in the IDE, export and normalize text sources, commit both ...
git add plc/
git commit -m "fix(plc): correct pallet-full sensor debounce time"
git push
git lfs unlock plc/project/palletizing.project
```

**Step 5 – Add CI checks** for XML validity, I/O list consistency, headless build, and simulation regression as described in section 8, running on a self-hosted build agent.

**Step 6 – Tag and manifest the release.**

```bash
# update releases/manifest.yaml with firmware, IDE version, library pins, checksums
git add releases/manifest.yaml
git commit -m "chore(release): manifest for cell-a 1.0.0"
git tag -a cell-a/v1.0.0 -m "Cell A 1.0.0: first controlled release; FW 5.30; IDE 2024.2"
git push origin main cell-a/v1.0.0
```

**Step 7 – Deploy and verify.** Download the CI-built package to the controller under a change ticket, write the release identifier into the controller's version variable, and run the drift check.

**Output**

```text
OK: 10.20.30.40 matches cell-a/v1.0.0
```

**Step 8 – Ongoing operation.** Scheduled drift checks report any mismatch; any online change triggers a mandatory upload, export, review, and release before the next shift.

**Conclusion**

Version control for PLC projects and model-based artifacts extends ordinary source-control practice to files that are proprietary, binary, graphical, or machine-generated. The workable approach combines text-based exports with normalization, Git LFS with locking for irreducibly binary files, custom diff and review aids, pinned toolchains, release manifests, CI on build agents with vendor tooling, and drift detection between the repository and running controllers. In robotics and automation, this ties every deployed controller, HMI, and plant model back to an exact, reviewed, reproducible revision, supporting safe changes, faster recovery, and audit evidence. Vendor capabilities differ widely, so each practice must be validated against the specific tools in use.

**Related Topics**

- Git LFS internals, locking, and storage management
- PLCopen XML and IEC 61131-3 language exchange formats
- Virtual commissioning and simulation-based testing for controllers
- OPC UA for identity, version reporting, and monitoring
- Product Data Management (PDM/PLM) integration with Git
- Simulink Project, model comparison, and continuous integration for models
- Software configuration management in functional safety standards
- Artifact registries and release packaging for embedded and controller software
- Secrets management and credential hygiene in engineering projects
- Semantic Versioning for function block libraries