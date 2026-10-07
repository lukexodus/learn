## Version Control for PLC Programs


**Version control** is the practice of recording changes to project files over time so that any earlier state can be recovered, compared, and audited. For PLC programs it covers the source project, hardware configuration, HMI and drive parameters, documentation, and the deployed code running inside the controller. Unlike typical software, PLC projects often live in proprietary binary formats, are changed online on a running machine, and control physical equipment, so version control must address both file management and the gap between "what is in the repository" and "what is running in the plant."

> Tool behavior, file formats, and export capabilities differ between vendors and software versions. Verify platform-specific details against current vendor documentation.

---

### Why Version Control Matters for PLCs

- **Traceability:** Know who changed what, when, and why, which supports troubleshooting and regulated environments.
- **Recoverability:** Restore a known-good program after a failed download, hardware failure, or bad edit.
- **Safe collaboration:** Multiple engineers can work on different features without overwriting each other.
- **Change control and compliance:** Regulated industries (pharmaceutical, food, medical devices) often need documented change history, for example under FDA 21 CFR Part 11 or GAMP 5 practices.
- **Detecting unauthorized or undocumented changes:** Comparing the running program with the approved baseline exposes online edits made during a breakdown.
- **Reproducible commissioning:** A tagged release lets a machine builder reproduce the exact software shipped with a serial number.
- **Cybersecurity:** Integrity of controller logic is a security concern (IEC 62443 addresses secure development and configuration management).

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Repository (repo) | The database of files and their full history |
| Commit | A recorded snapshot of changes with a message and author |
| Revision / Version | A specific state of the project |
| Branch | An independent line of development |
| Merge | Combining changes from two branches |
| Tag (VCS tag) | A named marker on a commit, such as a release `v2.1.0`. Unrelated to PLC tags |
| Baseline | An approved, frozen configuration used as a reference |
| Check-out / Check-in | Locking and releasing a file (centralized systems) |
| Diff | A comparison showing differences between two versions |
| Working copy | Local files a developer edits |
| Release | A tested, approved version deployed to production |
| Configuration management | The broader discipline of controlling versions, changes, and approvals |

---

### Version Control Systems

| System | Model | Typical PLC fit |
| --- | --- | --- |
| Git | Distributed | Best for text-based sources (IEC 61131-3 text, XML exports). Widely supported by CI tools and hosting platforms |
| Subversion (SVN) | Centralized | Handles large binary files and file locking well. Common in older automation shops |
| Perforce (Helix Core) | Centralized | Strong with large binaries and exclusive checkout |
| Vendor-integrated tools | Varies | Examples include vendor version control features inside engineering software and asset management products from automation vendors |
| Asset management platforms | Centralized, often with scheduled backups | Compare controller programs against stored baselines and alert on differences. Products exist from several vendors |

[Unverified: exact features and licensing of vendor-integrated and asset-management tools change frequently. Confirm in current documentation.]

---

### The Central Challenge: File Formats

Whether standard tools give useful diffs and merges depends on the project format.

| Format type | Examples | Diff/merge quality |
| --- | --- | --- |
| Plain text | Structured Text files, PLCopen XML, CODESYS text exports, ASCII source exports | Good. Line-based diffs are meaningful |
| Structured XML/JSON | PLCopen XML, vendor XML exports (some engineering tools provide them) | Moderate. Diffs work but can be noisy because of generated IDs, ordering, and timestamps |
| Proprietary binary | Native project archives (for example `.ap*`, `.ACD`, `.project`, `.gx3` and similar) | Poor. Git sees only "file changed" |
| Compressed archives | Project archive files (zipped) | Poor. Store them, but do not expect diffs |

**Key Points**

- A repository that stores only binary project files still provides history, backup, and traceability. It does not provide line-level review.
- When the engineering tool can export to text (PLCopen XML, source files, or an open API export), keep both the native project and the exported text in the repository. The native file is the authoritative project, and the export is for review and diffing.
- PLCopen XML (IEC 61131-10) is an open exchange format for IEC 61131-3 programs. Vendor support and completeness vary, and round-trip fidelity may be partial.

---

### Repository Structure

A predictable layout keeps every artifact needed to rebuild a machine in one place.

```plaintext
machine-line01/
├── README.md                 (scope, tools and versions, how to build/download)
├── CHANGELOG.md              (human-readable release history)
├── plc/
│   ├── project/              (native PLC project or archive)
│   ├── export/               (text exports for diff and review)
│   └── libraries/            (versioned function block libraries)
├── hmi/                      (HMI project and export)
├── drives/                   (drive parameter files)
├── network/                  (IP plan, device configuration, GSD/EDS files)
├── docs/                     (functional spec, I/O list, drawings, FAT/SAT records)
├── tests/                    (test scripts, simulation cases, FAT checklists)
├── tools/                    (scripts for export, validation, packaging)
└── releases/                 (approved release packages and checksums)
```

**Files to store:**

- PLC project, hardware configuration, and network settings
- HMI/SCADA projects and alarm configuration
- Drive, servo, and safety device parameter files
- Firmware version records (and the firmware files where the license permits)
- I/O lists, tag master lists, and electrical references
- Recipes and configuration data
- Third-party device description files (GSD, GSDML, EDS, ESI)

**Files to exclude** (use `.gitignore` or equivalent): temporary and cache files, compiled intermediates, lock files, user-specific settings, and backup copies generated by the IDE.

**Example: `.gitignore` for a text-and-archive PLC repository**

```gitignore
# Engineering tool temporary and user-specific data
*.tmp
*.bak
*.lock
~*
*.user
*.suo

# Compiled intermediates and caches (names vary by tool)
build/
.cache/
Temp/

# OS files
.DS_Store
Thumbs.db

# Large binary archives handled by Git LFS instead (see .gitattributes)
```

Adjust patterns per tool. Some engineering suites place required files in folders that look like caches, so review before ignoring.

---

### Git Workflow for PLC Projects

#### Handling Binary Project Files

Git stores full copies of binary files on each change, so repositories can grow quickly. **Git LFS** (Large File Storage) keeps large files outside the main history and stores pointers instead.

```plaintext
# .gitattributes
*.zip filter=lfs diff=lfs merge=lfs -text
*.ap17 filter=lfs diff=lfs merge=lfs -text
*.ACD  filter=lfs diff=lfs merge=lfs -text
*.lockable lockable
```

Merging binary files is not possible with standard tools. Two common rules:

1. **One editor at a time per project file.** Use file locking (Git LFS locks, SVN locks, or Perforce exclusive checkout) or a team convention.
2. **Split the project by module** where the engineering tool permits it (separate libraries, separate programs or controllers), so engineers can work in parallel.

#### Branching Strategy

```mermaid
gitGraph
    commit id: "v1.0.0 baseline"
    branch feature/conveyor-speed
    checkout feature/conveyor-speed
    commit id: "add speed ramp"
    commit id: "unit test"
    checkout main
    branch hotfix/estop-reset
    checkout hotfix/estop-reset
    commit id: "fix e-stop reset"
    checkout main
    merge hotfix/estop-reset id: "v1.0.1"
    merge feature/conveyor-speed id: "v1.1.0"
```

Guidelines:

- **`main`:** Always equals the approved, deployed (or deployable) program. Protect it so nothing is pushed without review.
- **Feature branches:** Short-lived, one change each. For binary projects, keep branches few and short to avoid impossible merges.
- **Hotfix branches:** Urgent corrections to production, merged back to main and to any active feature branches.
- **Release tags:** Tag each version deployed to a machine.
- **Per-site or per-customer variants:** Use branches or configuration files for variants. Prefer one code base with parameterized configuration over many divergent copies.

#### Commit Practices

- One logical change per commit.
- Write messages that state what changed and why, referencing a ticket or change request.
- Never commit unverified online edits without recording them as such.

**Example: Commit message template**

```plaintext
[CR-1042] Add speed ramp to Conv01 motor control

What: Added linear ramp (2 s) in FB_Motor for start and stop.
Why: Product tipping observed at start on Line 01.
Tested: Simulation cases SIM-014, SIM-015. Not yet tested on hardware.
Impact: Changes FB_Motor interface (new input RampTime_ms). Affects Conv01-Conv04.
Rollback: Revert this commit and download v1.0.1.
```

---

### Semantic Versioning for PLC Software

**Semantic versioning** uses `MAJOR.MINOR.PATCH`:

$$v = M.m.p$$

- **MAJOR ($M$):** Incompatible changes (changed interfaces, hardware changes, different data structures affecting HMI or recipes).
- **MINOR ($m$):** New functionality that is backward compatible.
- **PATCH ($p$):** Bug fixes and small corrections.

Consider adding **build or hardware metadata** such as `2.3.1+HW-B` for hardware revisions.

**Embed the version in the PLC itself** so it can be read from the HMI and compared with the repository:

```iecst
VAR_GLOBAL CONSTANT
    SW_VERSION_MAJOR : UINT := 2;
    SW_VERSION_MINOR : UINT := 3;
    SW_VERSION_PATCH : UINT := 1;
    SW_BUILD_ID      : STRING[16] := 'a1b2c3d';   (* short commit hash *)
    SW_RELEASE_DATE  : STRING[10] := '2026-09-30';
END_VAR

VAR_GLOBAL
    SW_VersionText   : STRING[24];
END_VAR
```

```iecst
SW_VersionText := CONCAT(
    CONCAT(CONCAT(UINT_TO_STRING(SW_VERSION_MAJOR), '.'),
           CONCAT(UINT_TO_STRING(SW_VERSION_MINOR), '.')),
    UINT_TO_STRING(SW_VERSION_PATCH));
```

Library and function block versions should be tracked separately, and the project should record which library versions it depends on.

---

### Online Changes and the "Running vs Repository" Gap

The largest risk unique to PLCs is a **drift** between the repository and the controller, caused by online edits, forced values, and direct downloads.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Repository and Controller Drift (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Repository and Controller Drift (svg_diagram)</text>
<rect x="40" y="60" width="180" height="70" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="130" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Repository</text>
<text x="130" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Approved baseline v2.3.1</text>
<rect x="420" y="60" width="180" height="70" rx="8" fill="#fff4e6" stroke="#f08c00" />
<text x="510" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Controller</text>
<text x="510" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Running program</text>
<line x1="220" y1="85" x2="420" y2="85" stroke="#495057" stroke-width="2" />
<polygon points="420,85 410,80 410,90" fill="#495057" />
<text x="320" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Download (release)</text>
<line x1="420" y1="110" x2="220" y2="110" stroke="#d6336c" stroke-width="2" stroke-dasharray="6,4" />
<polygon points="220,110 230,105 230,115" fill="#d6336c" />
<text x="320" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Upload and compare (audit)</text>
<rect x="200" y="170" width="240" height="90" rx="8" fill="#fff0f6" stroke="#d6336c" />
<text x="320" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Possible causes of drift</text>
<text x="320" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Online edits during breakdown</text>
<text x="320" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Forced I/O left in place</text>
<text x="320" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unrecorded parameter changes</text>
</svg>

**Practices to control drift:**

1. **Scheduled compare:** Periodically upload the running program and compare it with the repository baseline. Asset management tools can automate this.
2. **Post-change upload:** After any approved online edit, upload the controller program, commit it, and record the reason.
3. **Restrict access:** Use role-based access, keyswitch positions (RUN mode), and controller protection to limit who can change logic.
4. **Force management:** Record and review all forced points. Forces are not part of the source code and are easy to forget.
5. **Data versus logic:** Recognize that live data (recipes, counters, tuned values) change legitimately at runtime. Decide which data is part of the baseline and which is operational.
6. **Checksums and signatures:** Some platforms provide program signatures or checksums so a comparison can be made without reading all code. Availability and strength vary by product.

**Key Points**

- An upload from a controller may not include comments, symbol names, or original layout on some platforms, which makes the uploaded file less useful than the source project. Always keep the full source project as the authoritative version.
- Compare functions inside the engineering tool (offline versus online) are often the most practical diff for binary projects.

---

### Change Management Workflow

```mermaid
flowchart TD
    A["Change request raised"] --> B["Impact assessment: safety, process, HMI, documentation"]
    B --> C{"Approved?"}
    C -- No --> Z["Reject or defer, record decision"]
    C -- Yes --> D["Create branch and update working copy"]
    D --> E["Implement change"]
    E --> F["Simulate and unit test"]
    F --> G["Peer review of diff or compare report"]
    G --> H{"Review passed?"}
    H -- No --> E
    H -- Yes --> I["Merge to main, tag release"]
    I --> J["Backup current controller program"]
    J --> K["Download during planned window"]
    K --> L["Verify: upload and compare with tag"]
    L --> M["Functional test on machine"]
    M --> N["Update documentation and CHANGELOG"]
    N --> O["Close change request"]
```

Elements of a robust process:

- **Pre-download backup:** Always save the currently running program before overwriting it.
- **Peer review:** A second engineer reviews text diffs or, for binary projects, an exported compare report and a screen-share walkthrough.
- **Approvals:** Safety-related logic, interlocks, and alarm limits need additional sign-off. Functional safety changes typically require revalidation under the applicable standard (IEC 61511 for process, IEC 62061 or ISO 13849 for machinery), so consult those requirements.
- **Rollback plan:** Define how to return to the previous version, including hardware and HMI, before starting.
- **Documentation:** Record the change request number, version, date, author, reviewer, and test result.

---

### Automation with CI/CD

When the project includes text-based sources or a scriptable engineering tool, a **continuous integration (CI)** pipeline can run checks on every commit.

Typical pipeline stages:

1. **Lint:** Naming and formatting checks against the project standard.
2. **Static analysis:** Rules from tools such as those based on PLCopen coding guidelines, where supported.
3. **Compile/build:** Compile the project headlessly using the vendor's command-line interface or scripting API, if available.
4. **Simulation tests:** Run automated test cases against a PLC simulator or virtual commissioning model.
5. **Package:** Produce a release archive with checksums.
6. **Publish:** Attach the archive to a tagged release.

**Example: Pipeline definition (GitHub Actions style)**

```yaml
name: plc-ci
on:
  pull_request:
  push:
    branches: [main]
    tags: ["v*"]

jobs:
  checks:
    runs-on: self-hosted   # runner with the engineering tool installed
    steps:
      - uses: actions/checkout@v4
        with:
          lfs: true
      - name: Validate tag and object names
        run: python tools/validate_names.py plc/export/
      - name: Export project to text for diff
        run: python tools/export_project.py --out plc/export/
      - name: Build project
        run: python tools/build_project.py plc/project/
      - name: Run simulation tests
        run: python tools/run_sim_tests.py tests/
      - name: Package release
        if: startsWith(github.ref, 'refs/tags/v')
        run: python tools/package_release.py --version ${{ github.ref_name }}
```

The scripts in `tools/` in this example are placeholders. Whether a vendor tool can be driven headlessly, and what licensing applies to build servers, depends on the product [Unverified]. Many PLC engineering suites require a licensed desktop installation, which affects runner setup.

**Example: Release manifest generator with checksums**

```python
import hashlib, json, pathlib, sys

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def build_manifest(release_dir, version):
    files = sorted(p for p in pathlib.Path(release_dir).rglob("*") if p.is_file())
    return {
        "version": version,
        "files": [{"path": str(p.relative_to(release_dir)), "sha256": sha256(p)}
                  for p in files],
    }

if __name__ == "__main__":
    manifest = build_manifest(sys.argv[1], sys.argv[2])
    print(json.dumps(manifest, indent=2))
```

**Output** (illustrative)

```json
{
  "version": "2.3.1",
  "files": [
    {"path": "hmi/line01_hmi.zip", "sha256": "3f2a...c91d"},
    {"path": "plc/line01_plc.zip", "sha256": "9b71...04ae"}
  ]
}
```

A manifest lets a technician confirm that the file about to be downloaded matches the approved release.

---

### Reviewing Changes Effectively

| Project type | Review method |
| --- | --- |
| Text-based sources | Standard `git diff` and pull request review |
| Exported XML | Diff on the export, ignoring generated IDs and timestamps with a normalization script |
| Binary project | Engineering tool's compare feature, saved as a PDF or text report and attached to the pull request |
| Graphical languages (ladder, FBD) | Use visual compare in the IDE. Line diffs of the XML are hard to read |

**Example: Normalizing an XML export before diffing**

```python
import re, sys

TIMESTAMP = re.compile(r'(modificationDateTime|creationDateTime)="[^"]*"')
GUID = re.compile(r'(id|uid)="[0-9a-fA-F-]{8,}"')

def normalize(text):
    text = TIMESTAMP.sub(r'\1="X"', text)
    text = GUID.sub(r'\1="X"', text)
    return text

for path in sys.argv[1:]:
    with open(path, encoding="utf-8") as f:
        sys.stdout.write(normalize(f.read()))
```

Attribute names differ by tool, so adapt the patterns to the actual export format.

---

### Backup, Storage, and Disaster Recovery

Version control is not a substitute for controller backups, and a backup is not a substitute for version control.

| Practice | Purpose |
| --- | --- |
| Central, access-controlled repository | Single source of truth with an audit trail |
| Redundant hosting and off-site copies | Survive server or site loss. A common rule is **3-2-1**: 3 copies, on 2 media types, 1 off-site |
| Scheduled controller uploads | Capture the actual running state |
| Backup of engineering software and license info | Rebuild an engineering workstation later |
| Record of software versions used | An old project may open only with the same engineering software version |
| Restore drills | Verify that a backup can actually be restored |

**Key Points**

- Store the **engineering tool version and firmware versions** alongside each release. Upgrading the tool can make a project unopenable in an older version, and this is a frequent cause of failed recoveries.
- Keep installers or licensing instructions for legacy tool versions needed to maintain older machines.
- Encrypt repositories that contain intellectual property or sensitive configuration, and restrict access by role.

---

### Security and Access Control

- Use **role-based access**: read-only for technicians, write for engineers, protected merge rights for approvers.
- Require **authentication** with individual accounts, never shared logins, so the audit trail is meaningful.
- **Sign commits or tags** where the hosting platform supports it.
- Do not store **passwords, keys, or license secrets** in plain text in the repository. Use a secrets manager or encrypted storage. PLC project passwords, network credentials, and OPC UA certificates are examples.
- Log access to production-download packages.
- Align with **IEC 62443** guidance on configuration management and secure development practices where applicable.

---

### Regulated Environment Considerations

In validated systems (for example under GAMP 5 or 21 CFR Part 11), version control supports:

- **Unique version identification** of each configured item.
- **Audit trails** of who changed what and when.
- **Electronic signatures** on approvals, where the process requires them.
- **Documented traceability** from requirements through design, code, and test.
- **Periodic review** confirming the running configuration equals the validated baseline.

Whether a specific tool setup meets a regulation is a compliance determination that depends on the organization's validation approach, not on the tool alone.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Storing projects on a laptop or a shared folder only | Lost work, no history | Central repository with backup |
| Naming files `Project_final_v2_NEW.zip` | Ambiguity about the current version | Repository with tags and semantic versions |
| Skipping upload after online edits | Repository does not match the machine | Mandatory post-change upload and scheduled compare |
| Committing huge binaries into plain Git | Repository bloat | Git LFS or Perforce/SVN |
| Multiple engineers editing one binary project | Overwritten work | Locks or modular project split |
| Missing tool or firmware versions | Cannot reopen or restore | Record versions in `README` and manifest |
| No rollback plan | Extended downtime after a bad download | Pre-download backup and rehearsed rollback |
| Secrets in the repository | Security exposure | Secrets management |
| Version number not in PLC | Cannot tell what is running | Embed version constants and display on HMI |
| Long-lived branches on binary projects | Unmergeable divergence | Short branches and frequent integration |

---

### Implementation Checklist

1. Choose a version control system suited to the project file format (Git with LFS, SVN, or Perforce).
2. Define the repository layout, `.gitignore` or equivalent, and file locking rules.
3. Establish a versioning scheme and embed the version in the PLC and HMI.
4. Write branching and commit rules, plus a change request template.
5. Enable text exports (PLCopen XML or source export) for review where the tool supports them.
6. Configure role-based access, individual accounts, and secrets handling.
7. Set up backups, off-site copies, and restore drills.
8. Schedule controller upload-and-compare audits against the baseline.
9. Add CI checks (naming, build, simulation tests) where the tools allow.
10. Record engineering tool and firmware versions with every release.
11. Train the team, then pilot the workflow on one machine before wider rollout.

**Conclusion**

Version control for PLC programs combines standard software configuration management with controls specific to industrial systems: proprietary file formats, online changes, physical consequences, and long equipment lifetimes. A central repository holding the full project (logic, hardware configuration, HMI, drive parameters, and documentation), semantic versioning embedded in the controller, disciplined change management, and regular comparison between the running controller and the approved baseline provide traceability, fast recovery, and safer collaboration. The specific tooling depends on how well the engineering platform supports text exports and automation, but the underlying practices remain the same across platforms.

**Related Topics**

- Git LFS, file locking, and SVN or Perforce for binary assets
- PLCopen XML (IEC 61131-10) import and export
- Automated testing and simulation for PLC code
- Virtual commissioning and digital twins
- Change management and MOC (Management of Change) procedures
- GAMP 5 and 21 CFR Part 11 for validated automation systems
- IEC 62443 secure development and configuration management
- OT asset management and program comparison tools
- Library and function block versioning
- Backup and disaster recovery for industrial control systems