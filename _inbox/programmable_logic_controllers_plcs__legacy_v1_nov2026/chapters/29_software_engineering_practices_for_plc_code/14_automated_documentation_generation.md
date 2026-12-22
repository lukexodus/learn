## Automated Documentation Generation


### Overview

**Automated documentation generation** is the practice of producing technical documentation (code references, I/O lists, tag dictionaries, alarm lists, cause-and-effect matrices, state diagrams, change histories, and release notes) directly from the authoritative engineering sources, using scripts or tools, instead of writing and maintaining it by hand.

PLC projects are documentation-heavy. Plants depend on accurate documentation for maintenance, commissioning, audits, safety reviews, and training. Hand-written documents drift away from the running code, and stale documentation is often worse than none because people trust it. Generating documentation from the same source that builds the controller program keeps the two aligned and makes regeneration a routine, repeatable step.

**Key Points**

- The central principle is **single source of truth**: documentation is derived from project sources, structured data, and version control history, not copied from them manually.
- Generated documents are **build artifacts**. They are regenerated on every release (or every change) and are not edited by hand.
- Automation excels at **factual, structural content** (interfaces, tag lists, call trees, version history). Human-authored content is still needed for intent, rationale, and operating guidance.
- Quality of generated output depends on quality of source: **structured comments, consistent naming, and modular code** produce much better documentation.
- Export formats, command-line access, and API support vary by vendor and version, so verify what your engineering tool can expose.
- Generated documents used as regulated records need version identification, traceability, and controlled retention.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Documentation generator** | A tool or script that reads sources and produces documents in a target format. |
| **Single source of truth** | One authoritative location for each fact, from which all other representations are derived. |
| **Docs-as-code** | Treating documentation like source code: text-based, version controlled, reviewed, built in a pipeline. |
| **Structured comment** | A comment with a defined syntax and tags (for example `@param`, `@brief`) that a tool can parse. |
| **POU (Program Organization Unit)** | An IEC 61131-3 unit: program, function block, or function. |
| **DUT (Data Unit Type)** | A user-defined type such as a structure or enumeration. |
| **I/O list** | A table of all physical and logical inputs and outputs with addresses, tags, descriptions, and signal characteristics. |
| **Tag dictionary** | A catalog of variables with names, data types, descriptions, units, and ranges. |
| **Cause-and-effect matrix (C&E)** | A table mapping causes (inputs, trips) to effects (outputs, actions). |
| **Call graph** | A diagram showing which blocks call which other blocks. |
| **PLCopen XML** | An XML interchange format for IEC 61131-3 programs. Vendor support and fidelity vary. |
| **Static site generator** | A tool that turns text sources (often Markdown) into a navigable website or document set. |
| **Traceability matrix** | A table linking requirements to code, tests, and evidence. |
| **Documentation drift** | The divergence between documentation and the actual system over time. |
| **Build artifact** | A generated output of a pipeline, retained with the release it describes. |

---

### Why Automate Documentation

| Problem with manual documentation | How automation helps |
| --- | --- |
| Documents become outdated after the first modification | Regeneration on each change keeps them current |
| Copy and paste errors in tag and I/O lists | Data is read directly from the source |
| Inconsistent formatting between engineers | Templates enforce uniform structure |
| Time spent on clerical work | Engineers focus on logic and review |
| Hard to prove which documentation matches which release | Generated documents carry version, commit, and timestamp |
| Review burden for large documents | Diffs of generated text highlight what actually changed |
| Missing documentation for rarely touched code | Generators flag undocumented elements |

Automation does not remove the need for judgment. It reduces mechanical effort and exposes gaps, such as a function block with no description.

---

### What Can and Cannot Be Generated

| Document type | Generation feasibility | Typical sources |
| --- | --- | --- |
| **Tag / variable dictionary** | High | Variable declarations, structured comments, tag exports |
| **I/O list** | High | Hardware configuration, symbol tables, I/O mapping files |
| **Function block interface reference** | High | POU declarations and structured comments |
| **Call graph / dependency map** | High | Static parse of POU bodies |
| **Alarm list** | High | Alarm configuration or tagged alarm definitions |
| **Cause-and-effect matrix** | Medium to high | Structured interlock definitions, if logic is data-driven |
| **State machine diagrams** | Medium | Enumerated states and transition tables, if encoded in a parseable pattern |
| **Network / topology diagrams** | Medium | Device and address configuration exports |
| **Change history and release notes** | High | Version control history, change request records |
| **Test reports and coverage** | High | CI test result files |
| **Traceability matrix** | Medium to high | Requirement IDs linked in commits, tests, and code |
| **Functional design specification narrative** | Low | Requires human authorship of intent, process description, and rationale |
| **Operating procedures and training material** | Low | Primarily human-written, can embed generated tables |
| **Electrical drawings** | Depends | Usually produced by ECAD tools, which may export data to feed the I/O list |

A practical approach is **hybrid documentation**: human-written narrative sections that embed or reference generated tables and diagrams.

---

### Documentation Generation Architecture

```mermaid
flowchart LR
    A["Sources: PLC code, HW config, tag exports, alarms, Git history, test results"] --> B["Extraction / Parsing"]
    B --> C["Normalized Data Model (JSON / YAML / SQLite)"]
    C --> D["Templates (Jinja2 / Markdown)"]
    D --> E["Rendering: Markdown, HTML, PDF, DOCX, CSV"]
    C --> F["Diagram Generation: Mermaid, Graphviz, SVG"]
    F --> E
    E --> G["Validation and Link Checks"]
    G --> H["Publish: Docs Site, Release Package, Archive"]
```

The key design idea is the **intermediate normalized data model**. Parsing happens once into a vendor-neutral structure, and multiple outputs (HTML site, PDF, CSV, diagrams) render from it. When the engineering platform changes, only the parser needs rewriting.

#### Pipeline Integration

Documentation generation fits naturally into a continuous integration pipeline:

1. Trigger on merge to the mainline or on release tags.
2. Extract data from the project and version control.
3. Generate documents and diagrams.
4. Validate (broken links, missing descriptions, schema checks).
5. Attach generated documents as release artifacts, with the commit hash and tool versions recorded.
6. Publish to an internal documentation site for browsing.

---

### Making Source Documentable

#### Structured Comments

Choose a comment convention that your extraction script (or tool) can parse. Using a consistent, simple format is more important than which format is chosen. IEC 61131-3 comments use `(* ... *)` and `//` in many environments, and some tools also support XML-style documentation comments. Verify your platform's comment features.

**Example**

```iecst
(*
  @brief   Controls a duty/standby pump pair with automatic changeover.
  @details Starts the duty pump on demand. If the duty pump faults or fails to
           prove run within the start timeout, the standby pump takes over.
  @version 2.1.0
  @change  CR-2026-0142
  @safety  none
*)
FUNCTION_BLOCK FB_PumpPair
VAR_INPUT
    Demand      : BOOL;   // @desc Run demand from sequence logic
    RunProofA   : BOOL;   // @desc Run feedback pump A
    RunProofB   : BOOL;   // @desc Run feedback pump B
    StartTimeout: TIME := T#5S; // @desc Max time to prove run, @range T#1S..T#60S
END_VAR
VAR_OUTPUT
    CmdA        : BOOL;   // @desc Start command pump A
    CmdB        : BOOL;   // @desc Start command pump B
    Fault       : BOOL;   // @desc Both pumps unavailable
END_VAR
```

Recommended tags (adapt to your convention):

| Tag | Purpose |
| --- | --- |
| `@brief` | One-line summary |
| `@details` | Longer behavior description |
| `@param` / `@desc` | Meaning of each variable |
| `@unit` | Engineering unit |
| `@range` | Valid range |
| `@version` | Block version |
| `@change` | Change request reference |
| `@safety` | Safety classification or `none` |
| `@see` | Related blocks or documents |
| `@requirement` | Requirement ID for traceability |

#### Naming and Structure Discipline

- Use consistent prefixes and naming rules so that generators can classify elements (for example `FB_`, `FC_`, `PRG_`, `ST_`, `E_`).
- Keep one function block per file or well-delimited section in text exports.
- Keep descriptions short, factual, and written for a maintenance technician, not only for the original author.
- Document **why**, not only **what**. Code already shows what it does.

---

### Extracting Data from PLC Projects

The extraction method depends on the platform. Common approaches:

| Approach | Description | Considerations |
| --- | --- | --- |
| **Native text sources** | Parse text-based project files directly | Best fidelity where the format is text. Format stability across tool versions varies. |
| **PLCopen XML export** | Export the project to XML and parse it | Standardized schema, but vendor extensions and unsupported features may be missing. |
| **Vendor text exports** | Formats such as vendor-defined XML or text exports of programs and tags | Format details are vendor-specific. Some are stable and widely documented. |
| **Automation API / SDK** | Use a vendor scripting interface to query the project | Powerful, but typically needs a licensed engineering installation on the machine. |
| **Tag and I/O exports** | CSV or spreadsheet exports of symbol tables and I/O configuration | Simple and robust for list-type documents. |
| **Controller upload** | Read data from the running device | Reflects actual state. Fidelity of comments and symbols can vary by platform. |

Whatever method is used, record the **tool version** and the **source commit** in the generated output, because exports can differ between tool versions.

#### Example: Parsing PLCopen XML for Function Block Interfaces

The following script reads a PLCopen XML file and produces a Markdown reference for each function block's inputs, outputs, and documentation. The namespace and element structure follow the PLCopen TC6 schema. Real exports from specific vendors may include additional or differently arranged elements, so test against your own files.

```python
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

NS = {"p": "http://www.plcopen.org/xml/tc6_0200"}


def text_of(elem):
    """Return plain text from a PLCopen documentation element (xhtml or text)."""
    if elem is None:
        return ""
    return " ".join("".join(elem.itertext()).split())


def type_name(var):
    t = var.find("p:type", NS)
    if t is None or len(t) == 0:
        return "?"
    child = t[0]
    tag = child.tag.split("}")[-1]
    if tag == "derived":
        return child.get("name", "?")
    if tag == "string":
        return "STRING"
    return tag


def read_section(block, section):
    rows = []
    iface = block.find("p:interface", NS)
    if iface is None:
        return rows
    for group in iface.findall(f"p:{section}", NS):
        for var in group.findall("p:variable", NS):
            rows.append({
                "name": var.get("name"),
                "type": type_name(var),
                "desc": text_of(var.find("p:documentation", NS)),
            })
    return rows


def render_table(rows):
    if not rows:
        return "_None_\n"
    out = ["| Name | Type | Description |", "|---|---|---|"]
    for r in rows:
        desc = r["desc"] or "_undocumented_"
        out.append(f"| `{r['name']}` | `{r['type']}` | {desc} |")
    return "\n".join(out) + "\n"


def main(xml_path, out_path):
    root = ET.parse(xml_path).getroot()
    lines = ["# Function Block Reference\n"]
    undocumented = 0
    for pou in root.findall(".//p:pou", NS):
        if pou.get("pouType") != "functionBlock":
            continue
        name = pou.get("name")
        lines.append(f"## {name}\n")
        lines.append(f"**Description:** {text_of(pou.find('p:documentation', NS)) or '_undocumented_'}\n")
        for title, section in (("Inputs", "inputVars"), ("Outputs", "outputVars")):
            rows = read_section(pou, section)
            undocumented += sum(1 for r in rows if not r["desc"])
            lines.append(f"### {title}\n")
            lines.append(render_table(rows))
    Path(out_path).write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {out_path}. Undocumented variables: {undocumented}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

**Output**



```
Wrote docs/fb_reference.md. Undocumented variables: 3
```

**Generated Markdown (excerpt)**

```markdown
## FB_PumpPair

**Description:** Controls a duty/standby pump pair with automatic changeover.

### Inputs

| Name | Type | Description |
|---|---|---|
| `Demand` | `BOOL` | Run demand from sequence logic |
| `RunProofA` | `BOOL` | Run feedback pump A |
| `StartTimeout` | `TIME` | Max time to prove run |
```

Reporting the **count of undocumented elements** turns the generator into a documentation quality gate.

---

### Generating Structured Lists

#### Tag Dictionary and I/O List

A tag dictionary or I/O list is a simple but valuable generated document. When source data is in CSV form, a short script can validate it and render it into several formats.

**Example**

```python
import csv
import sys
from collections import Counter
from pathlib import Path

REQUIRED = ["tag", "address", "datatype", "description", "unit", "signal_type"]
VALID_TYPES = {"BOOL", "INT", "DINT", "REAL", "STRING", "TIME"}


def load(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def validate(rows):
    errors = []
    dupes = [t for t, c in Counter(r["tag"] for r in rows).items() if c > 1]
    errors += [f"Duplicate tag: {t}" for t in dupes]
    addr = Counter(r["address"] for r in rows if r["address"])
    errors += [f"Duplicate address: {a}" for a, c in addr.items() if c > 1]
    for i, r in enumerate(rows, 2):
        for col in REQUIRED:
            if not r.get(col, "").strip():
                errors.append(f"Row {i} ({r.get('tag', '?')}): missing '{col}'")
        if r.get("datatype") and r["datatype"] not in VALID_TYPES:
            errors.append(f"Row {i} ({r['tag']}): unknown datatype '{r['datatype']}'")
    return errors


def to_markdown(rows):
    out = ["| Tag | Address | Type | Unit | Signal | Description |", "|---|---|---|---|---|---|"]
    for r in sorted(rows, key=lambda x: x["tag"]):
        out.append(f"| `{r['tag']}` | `{r['address']}` | {r['datatype']} | "
                   f"{r['unit']} | {r['signal_type']} | {r['description']} |")
    return "\n".join(out)


if __name__ == "__main__":
    rows = load(sys.argv[1])
    problems = validate(rows)
    for p in problems:
        print("ERROR:", p)
    if problems:
        sys.exit(1)
    Path(sys.argv[2]).write_text(to_markdown(rows), encoding="utf-8")
    print(f"OK: {len(rows)} tags written to {sys.argv[2]}")
```

**Output**



```
ERROR: Duplicate address: %IX0.3
ERROR: Row 14 (P201_RunCmd): missing 'description'
```

Validation here catches real engineering errors (duplicate addresses, missing descriptions) at documentation time, which makes the generator a quality tool as well as a publishing tool.

---

### Generating Diagrams

Diagrams are easier to keep current when generated from structured data using text-based diagram languages. Mermaid and Graphviz DOT are common choices and are both plain text, so they diff well in version control.

#### Call Graph from Source

A simple approach is to scan Structured Text sources for instantiations or calls of known blocks. This is a heuristic (it can miss dynamic or indirect calls and calls in graphical languages), so treat the result as an aid and not an authoritative proof.

**Example**

```python
import re
import sys
from pathlib import Path

DECL = re.compile(r"^\s*FUNCTION_BLOCK\s+(\w+)", re.I | re.M)
USES = re.compile(r"\b(\w+)\s*:\s*(FB_\w+)\s*;", re.I)


def build_graph(src_dir):
    edges = set()
    for path in Path(src_dir).rglob("*.st"):
        text = path.read_text(encoding="utf-8")
        parents = DECL.findall(text)
        if not parents:
            continue
        parent = parents[0]
        for _, child in USES.findall(text):
            edges.add((parent, child))
    return sorted(edges)


def to_mermaid(edges):
    lines = ["flowchart TD"]
    for a, b in edges:
        lines.append(f"    {a} --> {b}")
    return "\n".join(lines)


if __name__ == "__main__":
    print(to_mermaid(build_graph(sys.argv[1])))
```

**Output**



```
flowchart TD
    FB_PumpPair --> FB_Motor
    FB_PumpPair --> FB_Debounce
    FB_TankControl --> FB_LevelHysteresis
    FB_TankControl --> FB_PumpPair
```

When this output is embedded in a Markdown document, wrap it according to your documentation platform's diagram conventions.

#### State Machine Diagrams

If state machines follow a consistent pattern, such as an enumeration for states plus a transition table, a generator can render them.

**Example transition table (source data)**

```yaml
machine: Conveyor
states: [Stopped, Starting, Running, Stopping, Faulted]
transitions:
  - {from: Stopped,  to: Starting, on: "StartCmd AND NoFault"}
  - {from: Starting, to: Running,  on: "SpeedProven"}
  - {from: Starting, to: Faulted,  on: "StartTimeout"}
  - {from: Running,  to: Stopping, on: "StopCmd"}
  - {from: Running,  to: Faulted,  on: "OverloadTrip"}
  - {from: Stopping, to: Stopped,  on: "ZeroSpeed"}
  - {from: Faulted,  to: Stopped,  on: "FaultReset AND NoFault"}
```

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: StartCmd AND NoFault
    Starting --> Running: SpeedProven
    Starting --> Faulted: StartTimeout
    Running --> Stopping: StopCmd
    Running --> Faulted: OverloadTrip
    Stopping --> Stopped: ZeroSpeed
    Faulted --> Stopped: FaultReset AND NoFault
```

A powerful side effect of **data-driven state machines** is that the same table can generate the diagram, the documentation, the test cases, and even part of the PLC code, ensuring all four stay consistent.

#### Generated SVG Diagrams

For environments that render raw SVG, a script can emit SVG directly. The example below shows a simple generated signal-flow diagram.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 220" width="100%" role="img" aria-labelledby="gen1">
<title id="gen1">Generated Documentation Flow (svg_diagram)</title>
<rect x="0" y="0" width="800" height="220" fill="#ffffff" stroke="#cfd8e3" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Generated Documentation Flow (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="20" y="80" width="150" height="70" rx="8" fill="#e8f0fe" stroke="#1971c2" />
<text x="95" y="108">Project Sources</text>
<text x="95" y="128">(code, tags, I/O)</text>
<rect x="215" y="80" width="150" height="70" rx="8" fill="#e8f0fe" stroke="#1971c2" />
<text x="290" y="108">Parser /</text>
<text x="290" y="128">Data Model</text>
<rect x="410" y="80" width="150" height="70" rx="8" fill="#e8f0fe" stroke="#1971c2" />
<text x="485" y="108">Templates /</text>
<text x="485" y="128">Renderers</text>
<rect x="605" y="80" width="170" height="70" rx="8" fill="#d3f9d8" stroke="#2b8a3e" />
<text x="690" y="108">Docs Site, PDF,</text>
<text x="690" y="128">CSV, Release Notes</text>
</g>
<g stroke="#1971c2" stroke-width="2" marker-end="url(#ah)">
<line x1="170" y1="115" x2="213" y2="115" />
<line x1="365" y1="115" x2="408" y2="115" />
<line x1="560" y1="115" x2="603" y2="115" />
</g>
<text x="400" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#444444">Every output is regenerated from sources, never edited by hand.</text>
</svg>

---

### Templating

Templates separate presentation from data, so layout changes do not require changing extraction logic. Jinja2 is a common choice in Python. Other template engines work equally well.

**Example**

```python
from jinja2 import Environment, FileSystemLoader, StrictUndefined

env = Environment(
    loader=FileSystemLoader("templates"),
    undefined=StrictUndefined,   # fail loudly on missing data
    trim_blocks=True,
    lstrip_blocks=True,
)

context = {
    "project": "Line3-Control",
    "version": "2.4.1",
    "commit": "a3f9c1e",
    "generated_utc": "2026-11-08T06:00:00Z",
    "blocks": [
        {"name": "FB_PumpPair", "brief": "Duty/standby pump control",
         "inputs": [{"name": "Demand", "type": "BOOL", "desc": "Run demand"}]},
    ],
}

print(env.get_template("block_reference.md.j2").render(**context))
```



```
{# templates/block_reference.md.j2 #}
# {{ project }} Block Reference

Version {{ version }} | Commit `{{ commit }}` | Generated {{ generated_utc }}

{% for b in blocks %}
## {{ b.name }}

{{ b.brief }}

| Input | Type | Description |
|---|---|---|
{% for i in b.inputs %}
| `{{ i.name }}` | `{{ i.type }}` | {{ i.desc }} |
{% endfor %}
{% endfor %}
```

**Output**

```markdown
# Line3-Control Block Reference

Version 2.4.1 | Commit `a3f9c1e` | Generated 2026-11-08T06:00:00Z

## FB_PumpPair

Duty/standby pump control

| Input | Type | Description |
|---|---|---|
| `Demand` | `BOOL` | Run demand |
```

`StrictUndefined` makes the build fail if a template references data that does not exist, which is preferable to silently producing a document with blank values.

---

### Generating Release Notes and Change History

Version control and change management data can produce release documentation automatically, provided commits follow a convention that links them to change requests.

**Example commit convention**



```
Raise T-101 high-level alarm setpoint to 88 percent

Change-Request: CR-2026-0142
Type: parameter
```

**Example**

```python
import re
import subprocess
from collections import defaultdict

CR = re.compile(r"^Change-Request:\s*(CR-\d{4}-\d{4})\s*$", re.M)


def commits_between(prev_tag, new_tag):
    fmt = "%H%x1f%an%x1f%aI%x1f%s%x1f%b%x1e"
    out = subprocess.run(
        ["git", "log", f"{prev_tag}..{new_tag}", f"--pretty=format:{fmt}"],
        capture_output=True, text=True, check=True,
    ).stdout
    for rec in filter(None, out.split("\x1e")):
        h, author, date, subject, body = rec.strip("\n").split("\x1f")
        yield h[:7], author, date, subject, body


def release_notes(prev_tag, new_tag):
    by_cr = defaultdict(list)
    unlinked = []
    for h, author, date, subject, body in commits_between(prev_tag, new_tag):
        m = CR.search(body)
        (by_cr[m.group(1)] if m else unlinked).append((h, subject, author, date))
    lines = [f"# Release Notes {new_tag}", f"Changes since {prev_tag}", ""]
    for cr, items in sorted(by_cr.items()):
        lines.append(f"## {cr}")
        lines += [f"- `{h}` {s} ({a}, {d[:10]})" for h, s, a, d in items]
        lines.append("")
    if unlinked:
        lines.append("## Commits without a change request (review required)")
        lines += [f"- `{h}` {s} ({a})" for h, s, a, _ in unlinked]
    return "\n".join(lines)


if __name__ == "__main__":
    print(release_notes("v2.4.0", "v2.4.1"))
```

**Output**

```markdown
# Release Notes v2.4.1
Changes since v2.4.0

## CR-2026-0142
- `a3f9c1e` Raise T-101 high-level alarm setpoint to 88 percent (j.rivera, 2026-11-05)

## Commits without a change request (review required)
- `be41d90` Fix typo in HMI label (m.chen)
```

The "unlinked commits" section is deliberate. It exposes gaps in the change process instead of hiding them.

---

### Traceability Matrix Generation

When requirements, code, and tests carry identifiers, a generator can assemble a traceability matrix and report gaps.

**Example conventions**

- Requirements carry IDs such as `REQ-014`.
- Code references them with `@requirement REQ-014`.
- Test names or metadata include `REQ-014`.

**Example**

```python
import re
from collections import defaultdict
from pathlib import Path

REQ = re.compile(r"REQ-\d{3}")


def scan(root, pattern):
    hits = defaultdict(set)
    for p in Path(root).rglob(pattern):
        for rid in REQ.findall(p.read_text(encoding="utf-8", errors="ignore")):
            hits[rid].add(p.name)
    return hits


def matrix(all_reqs):
    code = scan("src", "*.st")
    tests = scan("tests", "*.py")
    rows = ["| Requirement | Implemented in | Verified by | Status |", "|---|---|---|---|"]
    for r in sorted(all_reqs):
        c = ", ".join(sorted(code[r])) or "none"
        t = ", ".join(sorted(tests[r])) or "none"
        status = "Covered" if code[r] and tests[r] else "GAP"
        rows.append(f"| {r} | {c} | {t} | {status} |")
    return "\n".join(rows)


print(matrix(["REQ-014", "REQ-021", "REQ-030"]))
```

**Output**



```
| Requirement | Implemented in | Verified by | Status |
|---|---|---|---|
| REQ-014 | Tank_Control.st | test_tank.py | Covered |
| REQ-021 | Recipe.st | none | GAP |
| REQ-030 | none | none | GAP |
```

A matrix showing the *existence* of a link does not prove the test is adequate. Reviewers still judge whether each linked test verifies the requirement.

---

### Documentation Toolchain Options

Capabilities vary by version and license, so confirm features before adopting a tool.

| Tool / approach | Typical use in PLC documentation |
| --- | --- |
| **Custom scripts (Python, PowerShell)** | Most flexible. Parse exports and render lists, diagrams, and reports. |
| **Jinja2 or similar template engines** | Render Markdown, HTML, or text from structured data. |
| **Doxygen** | Extracts structured comments from source into HTML and other formats. Support for IEC 61131-3 is not native, so it is usually used with filters or text conversion [Unverified for specific setups]. |
| **MkDocs, Sphinx, Docusaurus, mdBook** | Static site generators that build navigable documentation sites from Markdown or reStructuredText. |
| **Pandoc** | Converts between document formats, for example Markdown to DOCX, HTML, or PDF. |
| **Graphviz and Mermaid** | Text-defined diagrams generated from data. |
| **PlantUML** | Text-defined UML and sequence diagrams. |
| **Vendor reporting features** | Many engineering environments can print or export project documentation and cross-reference reports. Output format and customization vary by vendor. |
| **Vendor automation APIs** | Siemens TIA Portal Openness, Rockwell Logix Designer SDK, Beckhoff TwinCAT Automation Interface, and the CODESYS scripting engine can help extract project data. Licensing and supported operations depend on version. |
| **ECAD export integration** | Import I/O and device data from electrical design tools to avoid retyping. |
| **Dedicated OT management products** | Some asset management and version control products produce comparison and change reports. |

---

### Continuous Documentation Pipeline

Treat documentation like code: build it in the same pipeline as the software.

```yaml
stages: [extract, generate, validate, publish]

default:
  tags: [plc-build]

extract:
  stage: extract
  script:
    - python ci/export_project.py --out build/model.json   # wraps the vendor export
  artifacts:
    paths: [build/model.json]

generate:docs:
  stage: generate
  script:
    - python docs/gen_reference.py build/model.json docs/generated/
    - python docs/gen_io_list.py data/io_list.csv docs/generated/io_list.md
    - python docs/gen_release_notes.py "$PREV_TAG'' ''$CI_COMMIT_TAG" > docs/generated/release_notes.md
    - mkdocs build --strict
  artifacts:
    paths: [site/, docs/generated/]
    expire_in: never

validate:docs:
  stage: validate
  script:
    - python docs/check_undocumented.py build/model.json --max-undocumented 0
    - python docs/check_links.py site/

publish:site:
  stage: publish
  script:
    - powershell -File ci/publish_docs.ps1 -Source site -Version "$CI_COMMIT_TAG"
  rules:
    - if: '$CI_COMMIT_TAG'
```

Pipeline syntax varies by CI server. The structure (extract, generate, validate, publish) applies to any of them.

---

### Quality Checks for Generated Documentation

| Check | Purpose |
| --- | --- |
| **Undocumented elements** | Flag variables, blocks, and alarms lacking descriptions |
| **Broken cross-references** | Ensure links between documents resolve |
| **Schema validation** | Confirm structured inputs (CSV, YAML, JSON) match expected format |
| **Duplicate detection** | Catch duplicate tags, addresses, and alarm IDs |
| **Consistency across artifacts** | Compare PLC tags to HMI tags and alarm lists |
| **Template strictness** | Fail on missing data in templates |
| **Staleness check** | Compare the documented commit to the current commit |
| **Spell and terminology check** | Enforce consistent vocabulary and units |
| **Reproducibility check** | Regenerating from the same commit produces the same content |

$$\text{Documentation coverage}=\frac{N_{\text{documented elements}}}{N_{\text{total elements}}}\times100\%$$

Coverage measures presence of a description, not its accuracy or usefulness. A description such as "Variable 1" counts as documented but is useless, so reviews should sample the content quality.

---

### Handling Human-Written and Generated Content Together

| Strategy | Description |
| --- | --- |
| **Separate files** | Generated content lives in a `generated/` folder, excluded from manual editing and clearly marked. Human documents link to it. |
| **Include or transclude** | Narrative documents include generated tables at build time. |
| **Marker blocks** | Generated regions are delimited by markers and replaced on each run, leaving surrounding prose untouched. |
| **Header banner** | Each generated file begins with a notice that it is auto-generated, with source commit and timestamp. |

**Example generated-file banner**

```markdown
<!-- AUTO-GENERATED. DO NOT EDIT. -->
<!-- Source commit: a3f9c1e | Tool: docgen 1.4.2 | Generated: 2026-11-08T06:00:00Z -->
```

Protect generated folders in review rules (for example, requiring that changes to them come only from the pipeline) so manual edits are not silently overwritten.

---

### Regulated and Safety-Related Documentation

Where documentation supports regulated or safety-critical work:

- **Generated documents may be controlled records.** They need identification (document number, version), authorship or generator identity, approval where required, and retention under your quality system.
- **Tool qualification.** In regulated environments (for example GxP under 21 CFR Part 11 or EU GMP Annex 11), generation tools and templates may need validation proportionate to risk. Frameworks such as GAMP 5 describe risk-based approaches. Confirm expectations with your quality unit.
- **Functional safety.** Safety requirement specifications, safety logic descriptions, and verification records have standard-driven content expectations (for example under IEC 61511 or IEC 61508). Generated content can support these documents, but it does not by itself establish compliance, and review and approval remain human responsibilities.
- **Electronic signatures and approvals.** Generation produces content, and approval workflows must be handled in a controlled system.
- **Immutability of released documents.** A released document set should be stored with its release and not regenerated silently. Regeneration should create a new, identified version.
- **Reproducibility.** Record the tool versions, templates, and source commit used, so a document can be regenerated and verified later.

---

### Security and Confidentiality

Generated documentation can reveal sensitive details about the plant:

- Network addresses, device names, and topology.
- Control logic and process know-how.
- Credentials accidentally embedded in comments or configuration exports.

Practices:

- Scan sources and outputs for secrets before publishing.
- Apply role-based access to the documentation site.
- Separate public, internal, and restricted content, and redact as needed for vendors or auditors.
- Keep the documentation build infrastructure segmented from production control networks, as with other build systems.
- Review exported documents before sharing outside the organization.

---

### Adoption Roadmap

| Level | Capability | Typical Actions |
| --- | --- | --- |
| **0: Manual** | Hand-edited documents in office files | Inventory documents and identify which contain derivable facts |
| **1: Standardized sources** | Consistent naming, structured comments, CSV or structured I/O lists | Adopt comment conventions and naming rules |
| **2: Scripted lists** | Tag lists, I/O lists, and block references generated by scripts | Build parsers for existing exports, add validation |
| **3: Pipeline-integrated** | Documentation built on every merge or release, with quality gates | Add CI jobs, undocumented-element checks, release notes |
| **4: Diagrams and traceability** | Generated call graphs, state diagrams, and traceability matrices | Adopt identifiers for requirements, data-driven state tables |
| **5: Fully hybrid** | Controlled narrative plus generated content, published as a browsable, versioned site | Add access control, record retention, tool qualification where needed |

Start with one high-value, low-risk document, usually the tag or I/O list, and expand from there.

---

### Common Pitfalls

- **Editing generated files by hand**, so the next regeneration silently erases the changes.
- **Generating from stale exports** that no longer match the committed project.
- **Treating generated output as correct without review.** A generator faithfully reproduces whatever errors exist in the source.
- **Heuristic parsers presented as authoritative.** A regex-based call graph can miss calls, and the limitation should be stated in the document.
- **Undocumented generators.** Scripts and templates need their own documentation and version control.
- **Missing version stamps**, which make it unclear which release a document describes.
- **Descriptions that restate the name** (for example, `MotorRun` described as "Motor run") and add no information.
- **Unstable export formats across tool versions**, breaking parsers after an engineering software upgrade. Re-test parsers after upgrades.
- **Over-reliance on automation for narrative.** Process intent, operating philosophy, and rationale need human authors.
- **Exposing sensitive details** by publishing complete documentation without access control.
- **No validation stage**, so broken links, duplicates, and blanks reach readers.
- **Regenerating released documents in place**, which breaks the record of what was approved.
- **Documentation produced only at project end**, instead of continuously with the code.

---

**Conclusion**

Automated documentation generation keeps PLC documentation accurate, consistent, and traceable by deriving it from the same sources that build and version the control system. The effective approach is to standardize source conventions, extract data into a vendor-neutral model, render outputs through templates and diagram generators, validate the results in a pipeline, and publish them as versioned release artifacts. Automation covers factual and structural content well, while intent, rationale, and operating guidance still require human authorship and review. Export formats, automation interfaces, and tool behavior vary by vendor and version, and regulated or safety-related documents carry additional validation and approval obligations, so verify each extraction step on your own platform and confirm record requirements with your quality and safety functions.

**Related Topics**

- Change management and audit trails
- Backup and archive strategies
- Continuous integration for PLC projects
- Version control workflows for PLC projects (Git, PLCopen XML, text-based exports)
- Coding standards, naming conventions, and structured commenting for IEC 61131-3
- Data-driven state machines and model-based code generation
- I/O list management and ECAD-to-PLC data exchange
- Alarm philosophy and alarm rationalization documentation (ISA-18.2)
- Requirements management and traceability for control systems
- Cause-and-effect matrices and safety requirement specifications
- Computerized system validation (GAMP 5, 21 CFR Part 11, EU Annex 11)
- Docs-as-code platforms (MkDocs, Sphinx, Docusaurus) for industrial documentation
- Simulation and digital twins as documentation aids