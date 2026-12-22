## Docs as Code Workflows


### Definition and Scope

**Docs as code** is the practice of treating documentation with the same tools and disciplines as source code. Content lives as plain text in version control, changes arrive through reviewed pull requests, automated pipelines build and test it, and releases publish it together with the software it describes.

A **workflow** here is the end-to-end path a documentation change follows: authoring, review, automated verification, versioning, publishing, and feedback. Tool choice matters less than making that path short, automatic, and the default way documentation changes.

Robotics and automation projects benefit more than most because:

- **Documentation must match a specific release.** A robot in the field runs one exact software, firmware, and parameter set. Documentation for a different version can cause wrong calibration or unsafe operation.
- **Interfaces change often and are consumed by many teams.** Message definitions, parameter files, and launch files are already text. Reference pages can be generated from them so they cannot drift.
- **Several disciplines contribute.** Software, controls, electrical, and safety engineers all edit docs, so review and ownership rules must be explicit.
- **Field sites are offline or restricted.** The pipeline must produce portable bundles, not only a website.
- **Some documents are controlled records.** Instructions for use and safety documents need baselines, approvals, and traceability, which version control supports well.
- **Hardware variants multiply content.** One source with variant-specific builds beats copy-pasted manuals.

### Core Principles

| Principle | Meaning | Robotics Example |
| --- | --- | --- |
| **Plain-text sources** | Content is diffable text, with binaries kept to a minimum | Markdown pages, YAML parameters, diagram source files |
| **Same repository as the code** | Docs are versioned, branched, and tagged with the code they describe | `docs/` folder inside the motion-control repository |
| **Same pull request** | A behavior change and its documentation change ship together | A new parameter and its reference entry merge as one change |
| **Review like code** | Accuracy and audience fit are checked by a peer or subject-matter expert | A controls engineer reviews a tuning guide |
| **Automate the checks** | Machines verify builds, links, style, and examples | CI fails on a broken cross-reference |
| **Single source of truth** | Generate reference content from schemas and code | Message tables built from `.msg` files |
| **Build and publish continuously** | Every merge produces a current site, and every release produces a versioned one | Docs for v2.4 stay reachable after v2.5 ships |
| **Documentation has owners** | Each area has a responsible person or team | `CODEOWNERS` routes safety pages to the safety group |
| **Lower the contribution barrier** | Anyone can fix a typo in seconds | "Edit this page" links on every page |

### The Docs-as-Code Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 290" width="830" height="290" role="img">
<title>Docs as Code Pipeline (svg_diagram)</title>
<rect width="830" height="290" fill="#ffffff" />
<text x="415" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Docs as Code Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="115" height="70" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="77" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">1. Author</text>
<text x="77" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Edit text in a branch</text>
<rect x="155" y="70" width="115" height="70" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="212" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">2. Pull request</text>
<text x="212" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Code and docs together</text>
<rect x="290" y="70" width="115" height="70" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="347" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">3. Automated gates</text>
<text x="347" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Build, lint, links, tests</text>
<rect x="425" y="70" width="115" height="70" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="482" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">4. Review</text>
<text x="482" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Owner and SME approve</text>
<rect x="560" y="70" width="115" height="70" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="617" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">5. Merge and build</text>
<text x="617" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Versioned site, bundles</text>
<rect x="695" y="70" width="115" height="70" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="752" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">6. Publish</text>
<text x="752" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Site, offline bundle</text>
<line x1="135" y1="105" x2="153" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<line x1="270" y1="105" x2="288" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<line x1="405" y1="105" x2="423" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<line x1="540" y1="105" x2="558" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<line x1="675" y1="105" x2="693" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<path d="M 347 140 L 347 185 L 100 185 L 100 142" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#dc)" />
<text x="224" y="177" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Failed gate or requested change: back to author</text>
<path d="M 752 140 L 752 230 L 55 230 L 55 142" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#dc)" />
<text x="400" y="252" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Feedback: issues, search logs, support tickets, incident findings</text>
</svg>

```mermaid
flowchart TD
    A[Code or design change planned] --> B[Create branch]
    B --> C[Edit code and docs together]
    C --> D[Open pull request from template]
    D --> E{Automated gates pass?}
    E -->|No| C
    E -->|Yes| F[Preview site built for the PR]
    F --> G[Owner and subject-matter review]
    G --> H{Approved?}
    H -->|Changes requested| C
    H -->|Yes| I[Merge to main]
    I --> J[Build and publish development docs]
    J --> K{Release tag?}
    K -->|No| L[Collect feedback]
    K -->|Yes| M[Build versioned docs and offline bundles]
    M --> N[Publish and attach to release]
    N --> L
    L --> A
```

#### Stage Responsibilities

| Stage | Who | Output |
| --- | --- | --- |
| Author | Change author, or a technical writer | Docs edits on the same branch as the code |
| Pull request | Change author | Description states which docs changed and why, or why none are needed |
| Automated gates | CI | Pass/fail on build, links, style, generated-file drift, executable examples |
| Preview | CI | A temporary rendered site reviewers can browse |
| Review | Docs owner, plus a subject-matter expert for technical or safety content | Approval or requested changes |
| Merge and build | CI | Development site, and on release tags a versioned site and bundles |
| Publish | CI | Hosted site, downloadable offline bundle, attached release artifacts |
| Feedback | Everyone | Issues and improvements that re-enter the loop |

### Repository Layout

Keep documentation predictable so contributors know where content belongs. The layout below mirrors four reader needs: **tutorial** (guided first success), **how-to guide** (solve a specific task), **reference** (precise facts), and **explanation** (background and rationale). This grouping is the *Diátaxis* framework, and keeping each page in one mode makes pages easier to write and review.

```plaintext
repo/
├── README.md
├── CONTRIBUTING.md
├── CHANGELOG.md
├── CODEOWNERS                     # or .github/CODEOWNERS
├── mkdocs.yml                     # site configuration
├── docs/
│   ├── index.md
│   ├── tutorials/
│   ├── howto/
│   ├── reference/
│   │   ├── interfaces.md          # GENERATED from msgs/*.msg
│   │   └── parameters.md          # GENERATED from config/*.yaml
│   ├── explanation/
│   ├── adr/                       # Architecture Decision Records
│   ├── ops/                       # runbooks, troubleshooting
│   ├── safety/                    # controlled content, stricter review
│   ├── snippets/                  # reusable includes
│   ├── assets/                    # images, diagram sources
│   └── requirements.lock          # pinned docs toolchain (hash-verified)
├── msgs/                          # interface definitions (source of truth)
├── config/                        # parameter files (source of truth)
├── tools/
│   ├── gen_msg_docs.py
│   └── run_doc_snippets.py
├── .vale.ini
├── .vale/styles/
└── .github/
    ├── workflows/docs.yml
    └── pull_request_template.md
```

**Key Points**

- Generated files are committed and marked as generated. CI regenerates them and fails if the committed copy differs, which enforces the single source of truth.
- Safety-related pages live in a dedicated folder so ownership and approval rules can target them by path.
- Pin the documentation toolchain (Python packages, Node packages, Vale packages) just as application dependencies are pinned. A tool upgrade should never silently break the docs build.

### Choosing Source Formats and Toolchains

#### Source Formats

| Format | Strengths | Limitations | Fits When |
| --- | --- | --- | --- |
| **Markdown (CommonMark / GitHub-Flavored)** | Ubiquitous, easy to learn, renders in code hosts | Limited native cross-referencing and semantic markup; extensions differ between tools | Broad contributor base, mostly prose |
| **MyST Markdown** | Markdown syntax with Sphinx directives and roles | Requires the Sphinx toolchain | Sphinx features with Markdown authoring |
| **reStructuredText** | Rich semantic markup, cross-references, directives | Steeper learning curve | Large API-centric documentation sets |
| **AsciiDoc** | Powerful includes, tables, and book structure | Smaller ecosystem than Markdown | Multi-repository manuals, publishing-grade output |

#### Site Generators and Toolchains

| Tool | Source Format | Strong Points | Watch Points |
| --- | --- | --- | --- |
| **MkDocs with Material theme** | Markdown | Fast setup, good search and navigation, YAML config, versioning via the `mike` tool | Plugin ecosystem varies in maintenance |
| **Sphinx** | reST, MyST | Cross-references, Python and C++ domains, multiple output builders (HTML, LaTeX/PDF, link check, doctest), many extensions | More configuration effort |
| **Docusaurus** | Markdown/MDX | Built-in versioning and localization, React components | Node toolchain; heavier for small projects |
| **mdBook** | Markdown | Single binary, simple book layout | Fewer features for large multi-version sites |
| **Antora** | AsciiDoc | Aggregates docs from multiple repositories and versions | AsciiDoc only |

**API reference generators:** Doxygen (C and C++), Sphinx autodoc or mkdocstrings (Python), rosdoc2 (ROS 2 packages, which wraps documentation tools around package metadata), OpenAPI generators (HTTP APIs), and protobuf documentation plugins.

**Selection guidance**

- Python-centric team wanting quick Markdown publishing: MkDocs with Material.
- Mixed C++ and Python API reference, PDF manuals, or requirements traceability: Sphinx, often combined with Doxygen.
- Documentation spanning many repositories: Antora or a monorepo with an aggregation step.
- [Unverified] The maintenance status and roadmaps of static-site tools and their plugins change over time, and some popular plugins have been reported to be moving toward successor projects. Check the current status of every tool before committing a long-lived product to it, and prefer tools with a plain-text source format so migration remains possible.

### Authoring Workflow

#### Same-Pull-Request Rule

A change that alters behavior, parameters, interfaces, or operating procedures updates the affected documentation in the same pull request. This avoids the failure mode where docs are written weeks later from memory. Add it to the team's **Definition of Done**, and use a pull request template as the enforcement point.

```markdown
## Summary
<!-- What changed and why? Link the issue. -->

## Documentation
- [ ] Docs updated in this PR (list pages)
- [ ] No docs impact (explain why)
- [ ] Generated reference regenerated (`python tools/gen_msg_docs.py ...`)
- [ ] Release notes / changelog entry added
- [ ] Physical behavior changed (speeds, stopping, calibration): operator docs and release notes flag it

## Safety and risk
- [ ] Does not touch safety-related documents, or the safety group is requested as reviewer

## Reviewer focus
<!-- Where do you want the closest attention? -->
```

#### Ownership and Routing

```text
# CODEOWNERS (illustrative)
/docs/                         @org/docs-maintainers
/docs/reference/interfaces.md  @org/architecture-group
/docs/ops/                     @org/operations
/docs/howto/calibration*.md    @org/controls-team
/docs/safety/                  @org/safety-reviewers
/msgs/                         @org/architecture-group
```

Branch protection should require review from code owners for protected paths. Exact setting names differ between hosting platforms.

#### Lowering the Barrier

- Configure an **edit link** on every page so readers can propose a fix directly (for MkDocs, the `repo_url` and `edit_uri` settings).
- Provide a `CONTRIBUTING.md` section specifically for docs, covering the local preview command, the style guide, and where things go.
- Give non-developers a browser-based edit path (the code host's web editor) and accept small fixes without heavy process.
- Allow a fast lane for typo and link fixes: automated gates still run, but a single approval suffices.

#### Documentation Review Checklist

- [ ] The page has a single mode (tutorial, how-to, reference, or explanation) and a clear intended reader
- [ ] Steps are numbered, one action each, with expected results
- [ ] Every physical quantity states its unit, and every pose or vector states its coordinate frame
- [ ] Commands and outputs were run, or are covered by an executable check
- [ ] Warnings appear before the step they apply to
- [ ] Terms match the glossary and are used consistently
- [ ] Links point to authoritative sources instead of duplicating content
- [ ] Version-specific statements name the versions (software, firmware, hardware revision)
- [ ] Screenshots have text equivalents and are reproducible or clearly dated

### Automation in CI

Automated gates keep reviewers focused on accuracy and clarity instead of mechanical defects.

| Gate | Purpose | Representative Tools | Suggested Policy |
| --- | --- | --- | --- |
| **Strict build** | Fail on broken references, missing pages, unresolved includes | `mkdocs build --strict`, `sphinx-build -W` | Blocking |
| **Generated-file drift** | Ensure generated pages match their sources | Project script with a `--check` mode | Blocking |
| **Link check** | Catch broken internal and external links | lychee, Sphinx `linkcheck` builder | Blocking for internal; non-blocking or scheduled for external (external sites are flaky) |
| **Markdown lint** | Consistent structure | markdownlint-cli2 | Blocking |
| **Prose lint** | Terminology, tone, banned phrases | Vale | Errors block; warnings advise |
| **Spell check** | Typos | codespell, Vale spelling with a project vocabulary | Blocking or advisory |
| **Docstring coverage** | Public API documented | interrogate (Python), Doxygen warnings | Blocking on new code |
| **Executable examples** | Examples actually work | doctest, pytest doc collection, snippet runner | Blocking |
| **Diagram render** | Diagram source compiles | Mermaid CLI, PlantUML, Graphviz | Blocking |
| **Schema and spec lint** | Valid API definitions | OpenAPI linters, protobuf compilers | Blocking |
| **Accessibility and image checks** | Alt text, image size | Custom scripts, HTML checkers | Advisory |

**Example**

```yaml
# .github/workflows/docs.yml (illustrative; action versions and flags change)
name: docs
on:
  pull_request:
    paths: ["docs/**", "msgs/**", "config/**", "src/**", "mkdocs.yml", "README.md"]
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0            # full history for revision dates and versioning

      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
          cache: pip

      - name: Install pinned docs toolchain
        run: pip install --require-hashes -r docs/requirements.lock

      - name: Generated reference is up to date
        run: python tools/gen_msg_docs.py msgs docs/reference/interfaces.md --check

      - name: Markdown lint
        run: npx --yes markdownlint-cli2 "docs/**/*.md" "README.md"

      - name: Prose lint
        run: |
          # Install Vale with its documented method (release binary or package manager)
          vale sync
          vale --minAlertLevel=error docs README.md

      - name: Build site (fail on warnings)
        run: mkdocs build --strict

      - name: Check internal links in built site
        run: lychee --offline --no-progress site/

      - name: Executable examples
        run: |
          pytest --doctest-glob="*.md" docs/
          python tools/run_doc_snippets.py docs/

      - name: Upload site artifact
        uses: actions/upload-artifact@v4
        with:
          name: docs-site
          path: site/

  deploy-dev:
    if: github.event_name == 'push' && github.ref == 'refs/heads/main'
    needs: build
    runs-on: ubuntu-latest
    permissions:
      contents: write
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install --require-hashes -r docs/requirements.lock
      - name: Publish development docs
        run: |
          git config user.name "docs-bot"
          git config user.email "docs-bot@example.invalid"
          mike deploy --push dev
```

**Key Points**

- Cheap, deterministic gates run on every pull request. Slow or flaky gates (external link checking) run on a schedule and open issues instead of blocking merges.
- Keep the docs build fast, ideally minutes. A slow pipeline discourages small documentation fixes.
- Restrict path filters carefully. A code change can invalidate a doc (a renamed parameter), so include source and config paths in the trigger list.
- Job permissions are minimal. Only the deploy job can write.
- Flags and options for `lychee`, `mike`, and `vale` vary by version, so verify against current tool documentation.

### Prose and Style Linting

Prose linters such as **Vale** apply a written style guide automatically. They enforce terminology, catch banned phrases, and keep tone consistent so human reviewers do not spend attention on it.

```ini
# .vale.ini
StylesPath = .vale/styles
MinAlertLevel = warning
Vocab = Robotics
Packages = Google

[*.md]
BasedOnStyles = Vale, Google, Project
Google.Passive = suggestion
Google.Headings = NO
```

```text
# .vale/styles/config/vocabularies/Robotics/accept.txt
ROS
URDF
lidar
odometry
[Pp]alletizer
teleoperation
```

```yaml
# .vale/styles/Project/NoPlaceholders.yml
extends: existence
message: "Remove '%s' before merging; track the gap as an issue instead."
level: error
ignorecase: false
tokens:
  - TODO
  - FIXME
  - TBD
  - XXX
```

Useful project rules for robotics documentation include a preferred-terms substitution list (for example, always "emergency stop", never a mix of "e-stop" and "estop" unless the glossary defines both), a rule against vague quantifiers next to numbers, and a check that pages under `docs/safety/` contain a required "Applies to versions" line. Rule syntax and available packages vary by Vale version, so consult its documentation.

### Single Source of Truth and Generated Documentation

Hand-typed copies of information that already exists in code or schemas drift. Generate them instead.

| Source | Generated Documentation | Typical Generator |
| --- | --- | --- |
| Message, service, and action definitions (`.msg`, `.srv`, `.action`) | Interface reference with field, type, unit, meaning | Project script, or ROS interface introspection |
| Parameter YAML and schemas | Parameter tables with defaults, ranges, units | Script reading YAML or JSON Schema |
| OpenAPI or protobuf definitions | HTTP or RPC reference | OpenAPI and protobuf documentation tools |
| Source-code comments | API reference | Doxygen, Sphinx autodoc, mkdocstrings |
| CLI definitions | Command reference from `--help` output | argparse or click documentation extensions |
| Launch files and package manifests | Dependency and startup reference | Custom scripts |
| Dependency lock files | Bill of materials and versions page | SBOM tools |
| Test results | Verification report tables | Test-report converters |
| Cable schedules and I/O lists (CSV) | Wiring and I/O tables | Script rendering CSV to Markdown |

**Generated-file discipline**

1. Mark the file as generated, with the command to regenerate it.
2. Commit the generated file so reviewers see the effect of interface changes in the diff.
3. Run the generator in `--check` mode in CI and fail on differences.
4. Fail the generator on missing documentation, such as a field with no comment, so gaps are caught at the source.

**Example**

A generator that renders ROS 2 message definitions as Markdown. It requires every field to carry a comment stating its meaning and unit, and supports a `--check` mode for CI. The parser handles the common syntax only (fields, constants, comments) and ignores field default values.

```text
# msgs/MissionStatus.msg
# Mission execution state reported by the executor to the fleet manager.
uint8 IDLE=0        # no mission loaded
uint8 RUNNING=1     # mission executing
uint8 FAULT=2       # stopped by a fault; operator action required

builtin_interfaces/Time stamp   # time the state was sampled [ROS clock]
uint8 state                     # one of the constants above
float32 progress                # fraction of mission complete, 0.0 to 1.0 [dimensionless]
float32 speed_mps               # current base speed [m/s]
```

```python
#!/usr/bin/env python3
"""gen_msg_docs.py - render ROS 2 .msg definitions as Markdown (illustrative sketch).

Usage:
    python tools/gen_msg_docs.py msgs docs/reference/interfaces.md           # write
    python tools/gen_msg_docs.py msgs docs/reference/interfaces.md --check   # CI drift check
"""
import argparse
import re
from pathlib import Path

LINE_RE = re.compile(
    r"^(?P<type>[\w/\[\]<=]+)\s+(?P<name>\w+)(?:\s*=\s*(?P<value>\S+))?\s*(?:#\s*(?P<comment>.*))?$"
)


def parse_msg(path: Path) -> dict:
    description, fields, constants = [], [], []
    in_header = True
    for raw in path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line:
            in_header = False
            continue
        if line.startswith("#"):
            if in_header:
                description.append(line.lstrip("#").strip())
            continue
        in_header = False
        match = LINE_RE.match(line)
        if not match:
            raise ValueError(f"{path}: cannot parse line: {raw!r}")
        entry = match.groupdict()
        (constants if entry["value"] else fields).append(entry)
    return {"name": path.stem, "description": " ".join(description),
            "fields": fields, "constants": constants}


def cell(text: str | None) -> str:
    return (text or "").replace("|", "\\|")


def render(msgs: list[dict]) -> str:
    out = ["[//]: # (GENERATED FILE. Edit msgs/*.msg, then run tools/gen_msg_docs.py.)",
           "", "# Message reference", ""]
    for msg in msgs:
        out += [f"## {msg['name']}", "", msg["description"], ""]
        if msg["constants"]:
            out += ["| Constant | Value | Meaning |", "|---|---|---|"]
            out += [f"| `{c['name']}` | {c['value']} | {cell(c['comment'])} |" for c in msg["constants"]]
            out.append("")
        out += ["| Field | Type | Description |", "|---|---|---|"]
        out += [f"| `{f['name']}` | `{f['type']}` | {cell(f['comment'])} |" for f in msg["fields"]]
        out.append("")
    return "\n".join(out)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("src", type=Path)
    ap.add_argument("dest", type=Path)
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()

    msgs = [parse_msg(p) for p in sorted(args.src.glob("*.msg"))]
    undocumented = [f"{m['name']}.{f['name']}" for m in msgs for f in m["fields"] if not f["comment"]]
    if undocumented:
        print("Fields without a comment (state meaning and unit):")
        for name in undocumented:
            print(f"  {name}")
        return 1

    text = render(msgs)
    if args.check:
        if not args.dest.exists() or args.dest.read_text(encoding="utf-8") != text:
            print(f"{args.dest} is out of date; run gen_msg_docs.py and commit the result.")
            return 1
        print("Generated docs are up to date.")
        return 0

    args.dest.write_text(text, encoding="utf-8")
    print(f"Wrote {args.dest} ({len(msgs)} messages)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
```

**Output**

Generated `docs/reference/interfaces.md` (illustrative):

```markdown
[//]: # (GENERATED FILE. Edit msgs/*.msg, then run tools/gen_msg_docs.py.)

# Message reference

## MissionStatus

Mission execution state reported by the executor to the fleet manager.

| Constant | Value | Meaning |
|---|---|---|
| `IDLE` | 0 | no mission loaded |
| `RUNNING` | 1 | mission executing |
| `FAULT` | 2 | stopped by a fault; operator action required |

| Field | Type | Description |
|---|---|---|
| `stamp` | `builtin_interfaces/Time` | time the state was sampled [ROS clock] |
| `state` | `uint8` | one of the constants above |
| `progress` | `float32` | fraction of mission complete, 0.0 to 1.0 [dimensionless] |
| `speed_mps` | `float32` | current base speed [m/s] |
```

CI output when someone edits a `.msg` file but forgets to regenerate:

```plaintext
docs/reference/interfaces.md is out of date; run gen_msg_docs.py and commit the result.
```

**Key Points**

- Interface changes now show up as a documentation diff in the same pull request, and a field without a unit or meaning cannot merge.
- The script checks that a comment exists, not that it is correct. A reviewer still judges accuracy.
- Prefer an established generator or interface-introspection tool where one exists. A small script is appropriate for project-specific conventions.

### Executable and Tested Documentation

Documentation examples decay silently unless something runs them. Treat examples as tests.

| Technique | Applies To | Mechanism |
| --- | --- | --- |
| **Doctest** | Python API examples in docstrings and Markdown | `pytest --doctest-modules` and `--doctest-glob="*.md"`; Sphinx `doctest` builder |
| **Snippet inclusion from real files** | Code samples | Include lines from tested source files instead of pasting (Sphinx `literalinclude`, MkDocs snippet includes) |
| **Marked shell blocks** | Setup and how-to commands | A runner executes marked blocks in a disposable container or simulation |
| **Golden output checks** | CLI output shown in docs | Compare command output with the documented output |
| **Notebook execution** | Tutorials in notebooks | Execute notebooks in CI and fail on errors |
| **Screenshot regeneration** | UI and visualization images | Scripted capture from simulation, with the script versioned |

**Example**

A marker line makes a shell block executable. The marker renders as nothing in the published page.

```markdown
[//]: # (doc-test)
```bash
ros2 pkg list | grep -q palletizer_controller
ros2 interface show palletizer_msgs/msg/MissionStatus | grep -q speed_mps
```
```

```python
#!/usr/bin/env python3
"""run_doc_snippets.py - execute Markdown shell blocks marked for testing.

WARNING: this runs documentation commands. Run only inside a disposable container
or CI job, and never against real hardware.
"""
import re
import subprocess
import sys
from pathlib import Path

BLOCK = re.compile(r"^\[//\]: # \(doc-test\)\s*\n```(?:bash|sh)\n(.*?)\n```",
                   re.MULTILINE | re.DOTALL)


def main(root: str) -> int:
    failures = 0
    for md in sorted(Path(root).rglob("*.md")):
        for index, script in enumerate(BLOCK.findall(md.read_text(encoding="utf-8")), start=1):
            result = subprocess.run(["bash", "-euo", "pipefail", "-c", script],
                                    capture_output=True, text=True, timeout=300)
            print(f"{'ok  ' if result.returncode == 0 else 'FAIL'} {md} block {index}")
            if result.returncode != 0:
                failures += 1
                print(result.stderr[-500:])
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "docs"))
```

Commands that move hardware must never be marked executable. Test hardware procedures manually or in a controlled hardware-in-the-loop rig, and record the result in a test report. For hardware-dependent guides, a "last verified on hardware revision X, software version Y" line with a date lets readers judge freshness.

### Diagrams as Code

Store diagram **source** in the repository and render it in the build, so diagrams are diffable, reviewable, and updatable by anyone.

| Tool | Best For | Notes |
| --- | --- | --- |
| **Mermaid** | Flowcharts, sequence diagrams, state machines | Renders natively in many Markdown environments; simple syntax |
| **PlantUML** | UML, component, deployment diagrams | Needs a Java runtime or rendering service |
| **Graphviz (DOT)** | Dependency and network graphs | Automatic layout; good for generated graphs |
| **Structurizr (C4 DSL)** | Layered architecture (context, container, component) | One model can produce several views |
| **D2 and similar** | General diagrams | Newer ecosystem; verify maturity for long-lived use |

**Guidelines**

- Give every diagram a title, a stated scope, and a legend where symbols are not obvious.
- Do not mix abstraction levels. A context diagram and a class diagram are separate diagrams.
- Generate diagrams from data where possible (a dependency graph from package manifests, a state machine from the code's transition table).
- Provide a text description or caption so the information is available to screen readers and searchable.
- Rendering pipelines differ. Some environments render Mermaid from a fenced block, and others need a pre-rendered image from a command-line renderer, so confirm how the target site handles it.

```text
# Example: generate a package dependency graph in CI
colcon graph --dot > docs/assets/deps.dot
dot -Tsvg docs/assets/deps.dot -o docs/assets/deps.svg
```

For binary sources (CAD exports, photographs, large images), store them with a large-file mechanism such as Git LFS and keep a text description alongside. Never rely on an image as the only carrier of a procedure.

### Versioning and Release

Documentation for one version must remain available after the next ships, because fielded robots run older releases.

**Practices**

- **Tag docs with code.** Because docs live in the same repository, a release tag captures both.
- **Maintain aliases:** `dev` (main branch), `latest` (newest release), and `stable` or an explicit LTS version, plus every supported release.
- **Show a banner** on outdated versions pointing to the current one.
- **State compatibility** on each page or in a matrix: software version, firmware version, hardware revision, and middleware distribution.
- **Redirect renamed pages** so bookmarks and links from alerts and error messages do not break (for MkDocs, a redirects plugin).
- **Retire old versions deliberately**, aligned with the product's support policy.

```text
# Publishing versioned docs with mike (MkDocs)
mike deploy --push --update-aliases 2.4 latest
mike set-default --push latest
mike list
```

Sphinx-based projects can use the Read the Docs versioning model or a multiversion extension. Docusaurus provides a `docs:version` command that snapshots the current docs.

```mermaid
sequenceDiagram
    participant Dev as Maintainer
    participant CI as CI pipeline
    participant Site as Docs site
    participant Rel as Release page
    Dev->>CI: Push release tag v2.4.0
    CI->>CI: Build docs from the tagged commit (strict)
    CI->>CI: Stamp version, commit hash, and build date
    CI->>Site: Deploy as version 2.4
    CI->>Site: Move alias "latest" to 2.4
    CI->>CI: Build offline bundle (HTML archive, PDF manuals)
    CI->>Rel: Attach offline bundle and checksums
    Rel-->>Dev: Release ready with matching documentation
```

**Stamping version information**

```python
# docs/conf.py (Sphinx) - illustrative
import os
import subprocess

release = os.environ.get("DOCS_VERSION", "dev")
commit = subprocess.run(["git", "rev-parse", "--short", "HEAD"],
                        capture_output=True, text=True).stdout.strip()
html_last_updated_fmt = "%Y-%m-%d"
rst_epilog = f".. |commit| replace:: {commit}"
```

Every controlled or offline document should display its version, commit identifier, and build date, so a printed page or a PDF found on a technician's tablet can be traced to an exact release.

### Publishing and Hosting

| Option | Suits | Considerations |
| --- | --- | --- |
| **Static hosting from CI** (GitHub Pages, GitLab Pages, object storage plus CDN) | Public or internal sites | Simple and cheap; access control depends on the platform and plan [Unverified: private-page availability varies by host and tier] |
| **Managed docs hosting** (for example Read the Docs) | Sphinx and MkDocs projects | Built-in versions and pull request previews |
| **Internal web server behind single sign-on** | Proprietary or sensitive documentation | You operate it, but you control access and retention |
| **Offline bundle** (zipped HTML, PDF, or both) | Air-gapped customer sites, laptops in the field | Built in CI, checksummed, attached to the release |
| **In-product help** | Operator UIs | Embed or bundle a docs build inside the robot software image |

**Pull request previews.** Publishing a temporary rendered site per pull request lets subject-matter experts review the reader's view instead of raw Markdown. Delete previews when the pull request closes. Do not publish previews of confidential content to public URLs.

**Search.** Client-side search built into most generators works offline and needs no service, which suits field bundles. Hosted search services suit public sites and add an external dependency.

**Public versus internal content.** Separate documents by confidentiality at the repository or build level. A public site should never be built from a tree containing internal safety analyses, customer data, or credentials. Scan documentation sources for secrets and internal hostnames just as you scan code.

### Controlled Documents and Safety-Related Content

Some documents are **controlled records**: operator manuals, instructions for use, safety requirements and hazard analyses, verification reports. Version control provides the raw ingredients for document control (history, attribution, baselines), but whether a Git-based process satisfies a given quality-management or safety process is a question for your quality and safety engineers. [Unverified] Acceptance depends on the applicable standards and on assessors' expectations.

**Practices that support controlled content**

- **Baselines:** tag every release. A signed tag identifies the exact document set delivered.
- **Approvals:** require named approvers for protected paths through code-owner review, and keep the review record.
- **Traceability:** give requirements, hazards, and tests stable identifiers, and link them in text. Requirements-as-code tools such as Sphinx-needs, StrictDoc, or Doorstop can validate links and produce traceability matrices, so verify fit against your process.
- **Revision block and footer:** stamp document version, software and hardware versions covered, approval date, and commit identifier into exported PDFs.
- **Immutability of released artifacts:** archive the built PDF and site for each release, with checksums, in write-once storage.
- **Change control:** changes to safety-related pages follow the same approval path as safety-related code, including impact analysis.
- **Separation of drafts and released content:** drafts are visibly marked and never included in release bundles.

```yaml
# mkdocs.yml excerpt: keep controlled content separate and clearly labeled (illustrative)
nav:
  - Operation:
      - Operator manual: operation/operator-manual.md
  - Safety:
      - Safety manual: safety/safety-manual.md
      - Hazard log summary: safety/hazard-log.md
extra:
  doc_status: "Released"
  applies_to: "Software 2.4.x, controller firmware 1.8, hardware rev C"
```

Documentation and warnings address residual risk after engineering controls. They are not a substitute for a safe design, and docs-as-code automation is not a certified safety process.

### Robotics-Specific Patterns

- **Variant-specific builds.** Hardware variants (two gripper models, three site layouts) share most content. Use includes for shared sections, and conditional content or macros for differences. Sphinx supports `only` directives with build tags, and MkDocs supports a macros plugin with per-variant variables. Build one manual per variant in CI, and avoid maintaining copies.
- **Parameters as reference.** Generate parameter pages from the YAML that the launch system loads, including default, unit, valid range, and whether a parameter is safety-relevant. Fail the build if a parameter lacks a unit or description.
- **Per-site configuration documents.** Commit site configuration (network, calibration references, layout) to a private repository, and generate commissioning sheets from it so as-built documents match what is deployed.
- **Wiring and I/O tables from data.** Keep cable schedules and I/O maps as CSV, render them into pages, and use CI to detect duplicate pin assignments or unmapped signals.
- **Simulation-generated figures.** Script screenshots and plots from simulation with fixed seeds and scene files, so figures can be regenerated when behavior changes. [Inference] Regenerated figures may differ slightly between environments, so review visual diffs before accepting them.
- **Runbooks linked from alerts.** Include the runbook URL in the alert or error-message payload. A stable URL scheme and redirects protect those links when pages move.
- **Field bundles.** Build an offline archive per release, test it by opening it with networking disabled, and verify checksums on the target device.
- **Incident-driven updates.** After an incident, the postmortem action list includes documentation pull requests, tracked to completion.
- **Time-stamped verification.** Hardware procedures record the hardware revision and software version on which they were last verified.

### Measuring Documentation Health

Metrics show whether the workflow is working. Use them for trends and conversation, not to rank individuals.

**Docstring coverage** on public API:

$$C_{doc} = \frac{N_{documented}}{N_{public}} \times 100$$

**Docs-in-PR rate:** among code changes that alter behavior, the fraction that also change documentation.

$$\rho = \frac{N_{PR\ with\ docs}}{N_{PR\ requiring\ docs}}$$

**Freshness** over a review window $W$, where $r_p$ is the last review or modification date of page $p$:

$$F = \frac{\left|\{p : t - r_p \le W\}\right|}{N_{pages}}$$

**Drift** of a page against the code it describes, in days (zero when the page is at least as recent as its code):

$$D_p = \max\left(0,\; t_{code}(p) - t_{doc}(p)\right)$$

**Pipeline health:** median docs build time $T_{build}$, gate failure rate, and the share of failures caused by flaky checks. A rising $T_{build}$ discourages contributions.

**Illustrative risk model.** For a procedural page, the expected annual cost of staleness can be approximated by

$$E_{stale} = p_{stale} \times N_{uses} \times p_{harm} \times C_{harm}$$

where $p_{stale}$ is the chance the page is wrong, $N_{uses}$ is how often it is followed, $p_{harm}$ is the chance a wrong step causes damage or downtime, and $C_{harm}$ is the cost. [Inference] These inputs are estimates, so use the model to rank which pages deserve executable tests or frequent review, not to produce a precise figure.

| Signal | Healthy | Warning |
| --- | --- | --- |
| Docs-in-PR rate $\rho$ | High and stable | Falling, with "docs later" comments |
| Strict-build warnings | Zero | Growing list that people ignore |
| Generated-file drift failures | Occasional, fixed quickly | Frequent, or gate disabled |
| Freshness $F$ | Most pages reviewed within the window | Many pages with no owner or review date |
| Repeated support questions | Fall after docs improvements | Same questions recur |
| Median time to fix a reported doc error | Days | Weeks, or reports go untriaged |
| New-engineer time to first successful simulation run | Short and improving | Requires help from a veteran |

Metrics can be gamed. Docstring coverage rises with placeholder text such as "Gets the value," so pair numbers with periodic human review of content quality.

### Migrating from a Wiki or Word Documents

1. **Inventory** existing pages, with owner, last edit, audience, and traffic if available.
2. **Triage** each page into keep, merge, rewrite, or delete. Many wikis hold a large share of obsolete content, and migrating it preserves the problem.
3. **Convert** what remains with a converter such as Pandoc (for example, from MediaWiki or Word to GitHub-Flavored Markdown), then clean up the output by hand. Automated conversion loses table structure and image placement more often than expected.
4. **Restructure** by reader need (tutorial, how-to, reference, explanation) instead of copying the old hierarchy.
5. **Replace hand-maintained reference** with generated pages where a source of truth exists.
6. **Set redirects** from old URLs to new pages, and make the old wiki read-only with a banner.
7. **Pilot** with one team or product, refine templates and gates, then roll out.
8. **Retire** the old system on a published date.

```text
# Example conversion (verify options for your Pandoc version)
pandoc -f mediawiki -t gfm --wrap=none -o docs/howto/recalibrate-tcp.md old/Recalibrate_TCP.mediawiki
pandoc -f docx -t gfm --wrap=none --extract-media=docs/assets -o docs/howto/commissioning.md old/commissioning.docx
```

### Common Pitfalls and Anti-Patterns

- **Docs in a separate repository with no link to code changes.** Version alignment and same-PR updates become impossible.
- **Gates that are advisory forever.** A warning list nobody reads is noise. Make core gates blocking and keep the rest few and meaningful.
- **Slow or flaky pipelines.** Contributors stop updating docs. Keep the blocking path fast and move flaky checks to schedules.
- **Unpinned documentation toolchain.** A plugin update breaks the build on a Friday. Pin and update deliberately.
- **Hand-written copies of generated facts.** Parameter tables typed manually will diverge from the code.
- **Generated files not checked for drift.** Generated pages go stale even though a generator exists.
- **No owner.** Pages everyone may edit and nobody maintains rot first.
- **Everything is Markdown, including specifications needing structure.** Choose a format with the cross-referencing and validation your content requires.
- **Executable snippets that touch hardware.** Never automate commands that move actuators or change persistent configuration outside a controlled test setup.
- **Publishing internal content publicly.** Separate audiences at the build level, and scan for secrets.
- **Only the latest version is published.** Operators on older releases follow wrong instructions.
- **Screenshots as the only source of truth.** They age quickly and are not searchable.
- **Over-tooling before content exists.** Elaborate pipelines around a nearly empty docs tree waste effort. Start small and add gates as pain appears.
- **Treating docs review as optional for "small" changes.** Small changes to limits, units, or procedures can be high-impact. Route them through owners.
- **Ignoring non-developer contributors.** If only engineers can edit, operations and support knowledge never reaches the docs. Offer a low-friction path.
- **Assuming version control equals document control.** Controlled records need defined approval, baselines, and retention that a repository alone does not provide.

### Adoption Roadmap

1. **Move the sources.** Put documentation in the repository as plain text, with a README, a `docs/` folder, and a working local preview command.
2. **Build in CI.** Add a strict build and internal link check, and publish a development site on every merge.
3. **Enforce same-PR updates.** Add the pull request template and Definition of Done entry.
4. **Assign ownership.** Add `CODEOWNERS` entries and review dates for each docs area.
5. **Generate reference.** Replace the most drift-prone hand-written tables (interfaces, parameters) with generated pages and a drift check.
6. **Add quality gates.** Introduce markdown lint, prose lint with a project vocabulary, and docstring coverage on new code.
7. **Test examples.** Add doctests and safe, marked snippet execution.
8. **Version and bundle.** Publish versioned docs on release tags and build offline bundles with stamped version information.
9. **Harden controlled content.** Apply protected-path approvals, signed tags, archived release artifacts, and traceability for safety-related documents, in agreement with quality and safety engineers.
10. **Review and prune.** Track freshness and drift, retire stale pages, and fold incident findings into documentation changes.

### Adoption Checklist

- [ ] Documentation sources are plain text in the same repository as the code they describe
- [ ] A local preview command is documented and works from a clean checkout
- [ ] The docs toolchain is pinned with hashes, and updates are deliberate
- [ ] CI builds the site in strict mode and fails on broken references
- [ ] Generated reference pages have a drift check in CI
- [ ] Every field, parameter, and message states meaning, unit, and frame where applicable
- [ ] Pull requests use a template with a documentation section, and docs updates are part of the Definition of Done
- [ ] `CODEOWNERS` routes docs, interface, and safety content to the right reviewers
- [ ] Prose and Markdown linting run with a project vocabulary and a small set of blocking rules
- [ ] Examples are executed in CI, and hardware-moving commands are excluded from automation
- [ ] Diagram sources are versioned and rendered in the build
- [ ] Documentation is versioned per release, with `dev`, `latest`, and supported-version aliases
- [ ] Offline bundles are built per release, checksummed, and tested without network access
- [ ] Exported documents carry version, commit, and build date
- [ ] Internal and public content are separated at build time, and sources are scanned for secrets
- [ ] Controlled documents have baselines, named approvers, and archived release artifacts
- [ ] Redirects protect links from alerts, error messages, and external references
- [ ] Freshness, drift, and docs-in-PR rate are tracked and reviewed periodically
- [ ] A low-friction contribution path exists for operators, technicians, and support staff

**Conclusion**

Docs as code makes documentation a maintained part of the software instead of a separate afterthought. Plain-text sources in the same repository, updated in the same pull request, reviewed by owners, and verified by automated gates keep documentation aligned with the code. Generating reference content from interface definitions and parameter files removes the largest source of drift. Executable examples, versioned publishing, and offline bundles serve robots that run many releases in places without connectivity. Stricter handling of controlled and safety-related documents, developed with quality and safety engineers, extends the same workflow to compliance evidence. The workflow succeeds when contributing is easy, checks are fast and trusted, ownership is clear, and feedback from incidents and readers keeps flowing back into the sources.

**Related Topics**

- Documentation types, audiences, and the Diátaxis framework
- Static site generators and toolchains (MkDocs, Sphinx, Docusaurus, Antora)
- API reference generation (Doxygen, Sphinx autodoc, mkdocstrings, rosdoc2)
- Prose linting and style guides (Vale, markdownlint)
- Diagrams as code (Mermaid, PlantUML, Graphviz, C4 with Structurizr)
- Requirements and traceability as code (Sphinx-needs, StrictDoc, Doorstop)
- Architecture Decision Records and design review processes
- Runbooks, incident response, and postmortem practices
- Release management, semantic versioning, and changelog practice
- Reproducible builds and pinned toolchains in CI/CD
- Document control and safety documentation for machinery and robotics
- Technical writing, plain language, and localization