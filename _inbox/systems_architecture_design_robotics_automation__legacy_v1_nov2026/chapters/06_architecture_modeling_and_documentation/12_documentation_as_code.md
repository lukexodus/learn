## Documentation as Code


### Overview

**Documentation as Code** (often shortened to *docs-as-code*) is the practice of creating, storing, reviewing, building, and publishing documentation using the same tools and workflows that software teams use for source code. Documentation is written in plain-text formats (Markdown, AsciiDoc, reStructuredText, diagram-as-code languages), kept in version control next to the artifacts it describes, reviewed through pull requests, validated and built by continuous integration (CI), and published automatically.

For architecture work, the approach solves a persistent problem: architecture documents, diagrams, and decision records are written once in a word processor or drawing tool and then drift away from the system they describe. In robotics and automation, where hardware revisions, interface definitions, timing budgets, safety concepts, and software evolve at different rates, that drift produces stale deployment diagrams, wrong interface tables, and analyses based on outdated parameters. Docs-as-code makes documentation a maintained, testable, versioned part of the engineering system.

**Key Points**

- Docs-as-code applies **version control, review, automation, and release management** to documentation.
- It relies on **plain-text sources** that diff and merge well, with rendered outputs (HTML, PDF, diagrams) treated as **derived artifacts**.
- It is a natural delivery mechanism for the **arc42** template, **C4** diagrams (for example via Structurizr DSL or PlantUML), **Architecture Decision Records**, and content exported from models (SysML, Capella, AADL, DSLs).
- It reduces drift but does not eliminate it. Automation catches mechanical inconsistency, whereas correctness of content still depends on review and ownership.
- Tool ecosystems change quickly. Tool names, versions, and feature sets in this reference are representative and should be verified before adoption. *[Unverified: current maintenance status and feature sets of every named tool.]*

---

### Core Principles

| Principle | Meaning | Architecture example |
| --- | --- | --- |
| **Plain-text sources** | Content is stored in human-readable, diffable formats | `05_building_block_view.md`, `containers.dsl`, `ADR-0004.md` |
| **Single source of truth** | Each fact is defined once and referenced or generated elsewhere | Interface tables generated from `.msg` or `.proto` files |
| **Colocation** | Docs live in the same repository (or a linked one) as the code or models they describe | `docs/architecture/` beside `src/` |
| **Review as code** | Documentation changes go through pull requests with reviewers | Architecture changes and doc updates in one PR |
| **Automated build** | A pipeline renders, validates, and publishes docs | CI produces an HTML site and PDF on every merge |
| **Derived artifacts** | Images, tables, and reports are generated, not hand-maintained | Diagrams rendered from text sources |
| **Continuous delivery of docs** | Docs are published as soon as they are approved | Docs site updated on merge to the main branch |
| **Testability** | Docs are checked automatically | Link checking, style linting, consistency rules |
| **Ownership** | Every document or section has an accountable owner | `CODEOWNERS` entries for architecture folders |

---

### The Docs-as-Code Pipeline

```mermaid
flowchart LR
    AUTH["Author edits<br/>text sources and<br/>diagram code"] --> BR["Branch and<br/>pull request"]
    BR --> CI["CI pipeline"]
    CI --> LINT["Lint and validate<br/>(style, links, schema)"]
    LINT --> GEN["Generate content<br/>(interface tables,<br/>model exports)"]
    GEN --> REND["Render diagrams<br/>and build site/PDF"]
    REND --> PREV["Preview build<br/>for reviewers"]
    PREV --> REV["Peer review<br/>and approval"]
    REV --> MERGE["Merge to main"]
    MERGE --> PUB["Publish<br/>(docs site, PDF, artifact store)"]
    PUB --> READ["Readers:<br/>developers, operators,<br/>safety, management"]
```

| Stage | Purpose |
| --- | --- |
| Edit | Write content in text formats, ideally in the same IDE used for code |
| Pull request | Make changes reviewable and discussable, and link to issues or ADRs |
| Lint and validate | Reject broken links, style violations, malformed diagram code, and schema violations |
| Generate | Produce content that must not be hand-written (interface tables, exported model views) |
| Render and build | Convert sources into HTML, PDF, and images |
| Preview | Provide a temporary preview so reviewers see the rendered result |
| Publish | Deploy the approved build to a stable location, versioned per release |

---

### Choosing Formats and Toolchains

#### Markup Languages

| Format | Strengths | Limitations | Typical fit |
| --- | --- | --- | --- |
| **Markdown** | Ubiquitous, simple, good tooling and renderer support | Limited built-in structure (cross-references, includes, admonitions vary by dialect) | Repository docs, ADRs, wiki-like content |
| **AsciiDoc** | Rich structure: includes, cross-references, admonitions, tables, callouts, conditional content | Smaller ecosystem than Markdown | Structured architecture documents such as arc42 |
| **reStructuredText** | Strong cross-referencing and extension system (commonly with Sphinx) | Steeper learning curve | Python-centric projects, large technical manuals |
| **Structured data (YAML/JSON)** | Machine-readable, schema-validatable | Not directly readable as prose | Inputs for generated tables and reports |

Markdown dialects differ (for example CommonMark and GitHub Flavored Markdown). Verify which extensions (tables, footnotes, math, admonitions) your renderer supports.

#### Diagram-as-Code Options

| Tool | Notation | Notes *(verify current status)* |
| --- | --- | --- |
| **PlantUML** | UML, component, deployment, sequence, and many others | Mature and widely used. Requires Java and a rendering step. Has C4 support via libraries |
| **Mermaid** | Flowcharts, sequence, state, class, and other diagram types | Renders in many Markdown environments. Strong sequence support. UML component and deployment fidelity is limited |
| **Structurizr DSL** | C4 model (context, container, component, dynamic, deployment) | Model-based: elements are defined once and reused across views |
| **D2** | General diagrams | Text-based declarative language |
| **Graphviz (DOT)** | Graph layouts | Useful for generated dependency graphs |
| **Raw SVG** | Custom vector graphics | Full control but manual to maintain. Best for stable illustrations |

Prefer a **model-based** diagram tool (one model, many views) when many diagrams share the same elements. Prefer simple diagram-as-code when diagrams are few and independent.

#### Static Site and Document Generators

| Tool | Typical role *(verify current status)* |
| --- | --- |
| **MkDocs (with Material theme)** | Markdown-based documentation sites |
| **Sphinx** | reStructuredText or Markdown documentation with strong cross-referencing and PDF output |
| **Antora** | Multi-repository AsciiDoc documentation sites |
| **Asciidoctor / Asciidoctor PDF** | AsciiDoc rendering to HTML and PDF |
| **Docusaurus** | Markdown/MDX documentation sites |
| **Pandoc** | Format conversion (for example Markdown to PDF or Word) |
| **docToolchain** | Build tooling oriented toward arc42 and AsciiDoc workflows |

*[Inference: selection typically follows team skills, required output formats (HTML only versus formal PDF), and the number of repositories being aggregated.]*

---

### Repository Organization

#### Layout Options

| Option | Description | Trade-off |
| --- | --- | --- |
| **In-repo docs** | `docs/` folder in each code repository | Best colocation and PR-level consistency. Cross-repository views need aggregation |
| **Central architecture repository** | One repository for system-level architecture documentation | Clear ownership of system-level content. Risk of distance from code |
| **Hybrid** | Component docs in component repositories, system docs in a central repository, aggregated at build time | Balances both. Requires an aggregation pipeline |

**Illustrative layout (arc42-based):**

```text
docs/
├── architecture/
│   ├── index.adoc
│   ├── 01_introduction_and_goals.adoc
│   ├── 02_architecture_constraints.adoc
│   ├── 03_context_and_scope.adoc
│   ├── 04_solution_strategy.adoc
│   ├── 05_building_block_view.adoc
│   ├── 06_runtime_view.adoc
│   ├── 07_deployment_view.adoc
│   ├── 08_concepts.adoc
│   ├── 09_decisions/
│   │   ├── 0001-record-architecture-decisions.md
│   │   └── 0004-separate-safety-controller.md
│   ├── 10_quality_requirements.adoc
│   ├── 11_risks_and_technical_debt.adoc
│   └── 12_glossary.adoc
├── diagrams/
│   ├── workspace.dsl          # C4 model source
│   ├── runtime-safe-stop.puml # sequence diagram source
│   └── deployment.puml
├── generated/                 # derived content (not hand-edited)
│   └── interfaces.adoc
└── build/                     # rendered output (ignored by version control)
```

**Conventions worth adopting:**

- Keep **generated** and **rendered** content in clearly marked locations, and exclude rendered output from version control unless it must be archived.
- Use **stable file names** and **stable anchors or IDs** so cross-references and external links survive edits.
- Add a `README` explaining how to build the documentation locally.
- Use `CODEOWNERS` (or equivalent) to assign reviewers per folder.

---

### Diagrams as Code: Examples

Diagram sources live in the repository, are rendered during the build, and are reviewed as text. The following examples use the running theme of an autonomous mobile robot (AMR). *[Inference: illustrative models. Element names and protocols are examples.]*

**Structurizr DSL (C4 container view source):**

```structurizr
workspace "AMR Fleet Platform" "Illustrative model" {
    model {
        operator = person "Warehouse Operator"
        fleet = softwareSystem "AMR Fleet Platform" {
            api  = container "Fleet API" "Task assignment" "Service (REST/gRPC)"
            edge = container "Edge Autonomy Stack" "Perception and planning" "Linux, ROS 2"
            mcu  = container "Motion Firmware" "Velocity control" "C on RTOS"
        }
        operator -> api "Requests tasks" "HTTPS"
        api -> edge "Delivers tasks" "MQTT/TLS"
        edge -> mcu "Sends velocity commands" "CAN"
    }
    views {
        container fleet "Containers" {
            include *
            autolayout lr
        }
    }
}
```

**PlantUML (runtime view source):**

```plantuml
@startuml
participant "Safety Supervisor" as SS
participant "Motion Control" as MC
participant "Task Manager" as TM

SS -> MC : StopSignal (hardwired)
MC -> MC : command zero velocity, engage brake
MC -> TM : safetyStopActive
@enduml
```

**Why this helps reviews:** a pull request that renames `Motion Firmware` shows the exact text change, and the rendered preview shows the visual effect. In a model-based tool, the rename propagates to every view from one edit.

---

### Generating Documentation from Models and Code

The strongest form of docs-as-code generates parts of the documentation from authoritative sources instead of writing them by hand.

| Source | Generated documentation | Approach |
| --- | --- | --- |
| Interface definitions (`.msg`, `.srv`, `.action`, `.proto`, OpenAPI) | Interface reference tables | Parse definitions with a script and emit AsciiDoc or Markdown tables |
| Architecture models (Capella, SysML, AADL) | Views, allocation tables, timing tables | Model export or scripting APIs, then templating *(verify export capabilities per tool)* |
| DSL models (missions, configurations) | State diagrams, reference sections | Generators producing diagram code and text |
| Code structure | Dependency diagrams, module lists | Static analysis and export scripts |
| Configuration and parameter files | Parameter reference tables | Schema-to-document scripts |
| Test results and analysis outputs | Verification summaries, timing analysis reports | Pipeline steps that insert results with model and commit identifiers |

**Illustrative generator (interface table from a definition file).** *[Inference: sketch only. Parsing details depend on the actual definition format.]*

```python
#!/usr/bin/env python3
"""Generate an AsciiDoc table from a simple YAML interface catalog."""
import yaml

with open("interfaces/catalog.yaml", encoding="utf-8") as f:
    catalog = yaml.safe_load(f)

lines = [
    "[cols=\"2,2,1,1,3\",options=\"header\"]",
    "|===",
    "|Interface |Provider |Rate |Deadline |Semantics",
]
for item in catalog["interfaces"]:
    lines.append(
        f"|{item['name']} |{item['provider']} "
        f"|{item.get('rate', 'n/a')} |{item.get('deadline', 'n/a')} "
        f"|{item['semantics']}"
    )
lines.append("|===")

with open("docs/generated/interfaces.adoc", "w", encoding="utf-8") as out:
    out.write("// GENERATED FILE - DO NOT EDIT\n" + "\n".join(lines) + "\n")
```

The `GENERATED FILE - DO NOT EDIT` header and a CI check that regenerated output matches the committed file prevent hand edits from silently diverging.

---

### Continuous Integration for Documentation

#### Typical Checks

| Check | Detects | Example approach *(verify tools)* |
| --- | --- | --- |
| **Build success** | Broken syntax, missing includes, failed diagram rendering | Run the site or PDF build with warnings treated as errors |
| **Link checking** | Dead internal and external links | Link checker tools or built-in generator checks |
| **Prose and style linting** | Inconsistent terminology, style violations | Rule-based prose linters (for example Vale) and Markdown linters |
| **Spell checking** | Typographical errors | Spell-check tooling with a project dictionary |
| **Diagram validation** | Invalid diagram syntax | Render step fails on error |
| **Schema validation** | Malformed structured inputs (YAML/JSON catalogs) | JSON Schema validation |
| **Cross-artifact consistency rules** | Drift between documents and models | Custom scripts (for example "every deployed container exists in the container view") |
| **Generated-content freshness** | Hand edits or stale generated files | Regenerate in CI and fail on differences |
| **ADR hygiene** | Missing status, duplicate numbers, missing supersession links | Script over ADR front matter |
| **Ownership and metadata** | Missing owner or review date | Front-matter checks |

#### Illustrative CI Workflow

The following GitHub Actions-style fragment is a sketch. *[Unverified: action names, versions, and commands. Adapt to your CI system and pin versions.]*

```yaml
name: docs
on:
  pull_request:
    paths: ["docs/**", "interfaces/**", "models/**"]
  push:
    branches: [main]

jobs:
  build-docs:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Regenerate derived content
        run: python tools/generate_interfaces.py
      - name: Fail if generated files changed
        run: git diff --exit-code docs/generated/
      - name: Lint prose and links
        run: ./tools/lint_docs.sh
      - name: Consistency rules
        run: python tools/check_consistency.py
      - name: Build site and PDF
        run: ./tools/build_docs.sh
      - name: Upload preview artifact
        uses: actions/upload-artifact@v4
        with:
          name: docs-preview
          path: build/
```

**Practical points**

- Run heavier steps (full PDF builds, external link checks) on a schedule or on `main` if pull-request feedback becomes slow.
- Treat documentation warnings as errors once the baseline is clean, so quality does not erode.
- Pin tool versions in the pipeline so builds are reproducible.

---

### Review, Ownership, and Workflow

| Practice | Description |
| --- | --- |
| **Docs in the same pull request as the change** | Architecture-affecting code or model changes include their documentation updates. Reviewers check both |
| **Definition of done includes documentation** | A change is not complete until affected views, interface tables, and ADRs are updated |
| **Pull request templates** | Prompts such as "Does this change require an ADR?" and "Which views are affected?" |
| **Ownership files** | Map documentation folders to owners for automatic review requests |
| **Preview environments** | Rendered preview per pull request so reviewers do not need to build locally |
| **Review dates and staleness tracking** | A `last_reviewed` field per document, with a scheduled report of stale content |
| **Contribution guidance** | A short guide covering style, structure, how to build locally, and how to add diagrams |
| **Lightweight path for small edits** | Allow quick fixes with minimal ceremony, and reserve heavier review for architecture-significant content |

```mermaid
flowchart TD
    A["Architecture-affecting change<br/>(code, model, or interface)"] --> B["Update affected docs<br/>and diagram sources in same PR"]
    B --> C["CI: generate, lint, build, consistency rules"]
    C --> D{"Checks pass?"}
    D -->|"No"| B
    D -->|"Yes"| E["Reviewers inspect text diff<br/>and rendered preview"]
    E --> F{"Architecture-significant?"}
    F -->|"Yes"| G["Add or update ADR<br/>and notify architecture owner"]
    F -->|"No"| H["Merge"]
    G --> H
    H --> I["Publish versioned docs"]
```

---

### Versioning and Publishing Documentation

| Concern | Practice |
| --- | --- |
| **Version alignment** | Tag documentation with the same release identifiers as the software, models, and interfaces it describes |
| **Multiple published versions** | Publish per-release documentation sets (for example `latest`, `v2.1`, `v2.0`) so users of older robot software versions find matching docs |
| **Baselines** | Include documentation in baseline manifests, listing the documentation commit for each release |
| **Archival** | Store release PDFs or site snapshots as build artifacts for audit and certification evidence *(retention needs depend on the applicable process)* |
| **Provenance stamps** | Insert commit identifiers and build dates in generated outputs |
| **Access control** | Publish internal architecture documentation behind authentication where needed, and separate public and internal content |
| **Multi-format output** | HTML for daily use, PDF for formal reviews, and machine-readable exports for tooling |

For robots deployed in the field, keep a mapping from **deployed software version** to **documentation version** so support engineers read the description that matches the machine in front of them.

---

### Combining Docs-as-Code with Architecture Practices

| Practice | Role in a docs-as-code setup |
| --- | --- |
| **arc42** | The document skeleton: one file per section, assembled by the build |
| **C4 model** | Diagram source in Structurizr DSL or PlantUML, rendered into building block, runtime, and deployment views |
| **UML / SysML** | Diagram-as-code or exported views embedded in the documents |
| **AADL** | Analysis results and exported architecture views inserted with model version identifiers |
| **Capella / Arcadia** | Model exports (diagrams, tables) integrated as derived artifacts |
| **ADRs** | Markdown files reviewed through pull requests, indexed automatically |
| **DSLs and MDE** | Generators emit documentation views alongside code |
| **Model governance** | Documentation is a configuration item, baselined with models and checked by shared consistency rules |

---

### Applying Docs-as-Code to Robotics and Automation

*[Inference: the following adaptations reflect common practice. Applicable obligations depend on domain, standards, and organization.]*

| Concern | Recommendation |
| --- | --- |
| **Hardware descriptions** | Keep bills of materials, wiring summaries, and bus configuration descriptions in text or structured data, versioned with software, and link hardware revisions to documentation versions |
| **Safety documentation** | Keep the safety concept and its references in controlled, reviewed sources. Architecture documentation should link to safety documents and never duplicate safety arguments. Docs-as-code supports change history but does not replace required safety processes |
| **Timing and analysis results** | Generate timing tables from model properties or analysis outputs, and stamp them with model version and date so stale figures are detectable |
| **Measured versus assumed values** | Include a provenance column (assumed, estimated, measured) in generated parameter tables |
| **Interface contracts** | Generate interface reference pages from `.msg`, `.srv`, `.action`, `.proto`, or CAN database sources |
| **Environments** | Document hardware, simulation, and staging deployments from shared container definitions, with per-environment mappings |
| **Operations and field support** | Publish version-matched runbooks, update procedures, and diagnostic guides from the same repository |
| **Large binary assets** | Store photographs, CAD exports, and schematics with a suitable large-file mechanism, and reference them from text sources |
| **Non-developer contributors** | Provide editor setup, templates, and preview tooling so mechanical, electrical, and safety engineers can contribute without deep Git knowledge |

---

### Adoption Approach

```mermaid
flowchart TD
    A["1. Inventory existing docs<br/>(what exists, who owns it, where it lives)"] --> B["2. Choose formats and toolchain<br/>(record as an ADR)"]
    B --> C["3. Create repository structure<br/>and local build instructions"]
    C --> D["4. Migrate the highest-value documents first<br/>(context, building blocks, deployment, ADRs)"]
    D --> E["5. Add CI: build, links, lint"]
    E --> F["6. Introduce generated content<br/>(interface and parameter tables)"]
    F --> G["7. Add consistency rules<br/>and ownership"]
    G --> H["8. Publish versioned site and release PDFs"]
    H --> I["9. Measure usage and staleness"]
    I --> J["10. Iterate and expand coverage"]
    J --> F
```

**Practical guidance**

1. **Start small.** Migrate context, building block, deployment, and decision content first, since they are read most and drift fastest.
2. **Lower the barrier.** Provide templates, a one-command local build, and pull request previews.
3. **Automate before mandating.** Rules that CI enforces stay enforced. Rules that rely on memory do not.
4. **Do not convert everything.** Some legacy documents (formal contractual or externally supplied documents) may be better referenced than migrated.
5. **Keep the reader in mind.** A well-built pipeline still fails if the published output is hard to navigate. Provide search, an index, and a short "start here" page.
6. **Review the process regularly** and record significant tooling or structure changes as ADRs.

---

### Best Practices

1. **Keep sources in plain text** and treat rendered output as derived.
2. **Store documentation with the code and models it describes,** or aggregate it automatically from linked repositories.
3. **Update documentation in the same pull request as the change** that made it necessary.
4. **Generate whatever can be generated** (interface tables, parameter references, exported views) and mark it as generated.
5. **Use diagram-as-code** so diagrams are reviewable, diffable, and reproducible.
6. **Prefer a model-based diagram approach** when many views share the same elements.
7. **Automate build, link, style, and consistency checks in CI,** and treat warnings as errors once clean.
8. **Pin tool versions** and build in clean environments for reproducibility.
9. **Assign owners** and track review dates to expose staleness.
10. **Version and publish documentation per release,** and align documentation versions with software, model, and hardware revisions.
11. **Link, do not duplicate.** Reference requirements, safety documents, and standards from a single source.
12. **Make the docs easy to build and contribute to,** including for non-developers.
13. **Keep prose concise and structured,** with each diagram accompanied by a short explanation of what to notice.
14. **Record documentation-process decisions as ADRs.**

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Documentation in a repository nobody reads or reviews | Stale content despite good tooling | Integrate docs into pull request review and definition of done |
| Committing rendered images or PDFs as the only artifact | No diff or review, and outputs drift from sources | Commit sources, render in CI, and archive outputs as build artifacts |
| Hand-editing generated files | Changes lost on regeneration, silent divergence | `DO NOT EDIT` headers and CI checks that regenerate and diff |
| Tool sprawl (many formats and generators) | High maintenance and inconsistent output | Choose a small toolchain and record the choice |
| No local build path | Contributors cannot preview, so quality drops | Provide a one-command build and PR previews |
| Over-automation without ownership | Green pipelines with wrong content | Combine automation with named owners and review |
| Ignoring non-developer contributors | Domain experts stop contributing | Provide templates, editor setup, and support |
| Unstable file names and anchors | Broken links and references | Use stable names and identifiers, and check links in CI |
| Publishing only the latest docs | Users of older releases read mismatched documentation | Publish per-release versions |
| Documenting everything at equal depth | Low signal, high maintenance | Focus on architecturally significant, frequently misunderstood, and fast-changing content |
| Duplicating facts across files | Inconsistent statements | Establish a single source of truth and generate or reference |
| Treating documentation build success as proof of correctness | False confidence | Combine checks with review, ownership, and cross-artifact rules |
| Confusing docs-as-code with safety or certification evidence | Compliance gaps | Reference formal safety artifacts and follow the required process separately |
| Unpinned tool versions | Non-reproducible builds and unexplained output changes | Pin versions in CI and record them in baselines |

---

### Conclusion

Documentation as Code brings the discipline of software engineering to architecture documentation: text sources in version control, changes reviewed like code, automated builds and checks, and versioned publication aligned with releases. Its greatest value comes from combining that workflow with a single source of truth, so interface tables, parameter references, exported model views, and diagrams are generated or derived rather than retyped. For robotics and automation, where hardware, software, timing budgets, safety functions, and supplier interfaces evolve on different timescales, this approach keeps documentation aligned with the system, makes documentation state reproducible for design reviews and audits, and supports field teams with version-matched information. The approach works best when it is proportionate: start with the most valuable and fastest-drifting documents, automate what can be checked cheaply, assign clear ownership, and pair automated checks with human review, because a passing build shows that documentation is well-formed, not that it is correct.

**Related Topics**

- arc42 documentation template and its AsciiDoc/Markdown distributions
- C4 model with Structurizr DSL and PlantUML
- Architecture Decision Records and decision log automation
- Model governance, versioning, and consistency management
- Continuous integration pipelines for documentation and models
- Prose linting and style guides for technical documentation
- Static site generators (MkDocs, Sphinx, Antora, Docusaurus)
- Generating documentation from Capella, SysML, and AADL models
- Interface catalogs and schema-driven documentation
- Traceability between requirements, models, code, and documents
- Documentation for safety-related systems and evidence management
- Versioned documentation publishing and release management