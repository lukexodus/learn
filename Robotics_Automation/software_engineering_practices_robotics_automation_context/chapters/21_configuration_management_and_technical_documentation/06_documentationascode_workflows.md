## Documentation-as-Code Workflows


### Overview

Documentation-as-code is the practice of treating documentation with the same tooling discipline applied to source code: plain-text formats, version control, code review, automated testing, and continuous integration/continuous deployment (CI/CD). In robotic systems, where documentation must stay synchronized with fast-changing firmware, message schemas, and safety-relevant configuration, documentation-as-code reduces the drift that occurs when documentation lives in a separate, loosely-governed system such as a wiki or shared drive.

### Core Principles

**Key Points**

- **Plain-text source formats**: Documentation is authored in Markdown, reStructuredText (RST), or AsciiDoc rather than binary formats (Word, proprietary wiki exports), making it diffable and mergeable using standard version-control tooling.
- **Single source repository (or synchronized repositories)**: Documentation lives alongside the code it describes, ideally in the same Git repository, so a single pull request can update code, interface schemas, and the documentation that describes them together.
- **Automated generation where possible**: API references, message/interface schemas, and parameter tables are generated directly from source annotations or schema files rather than hand-maintained, closing the most common source of drift.
- **Review and CI enforcement**: Documentation changes go through the same pull-request review process as code, with automated checks (link validation, style linting, build verification) gating merges.
- **Versioned, buildable output**: Documentation is built into a deployable artifact (static site, PDF, or app-embedded help) via a reproducible build pipeline, tagged to match the software/firmware release it documents.

### Toolchain Components for Robotics Documentation

| Layer | Common Tools | Purpose |
| --- | --- | --- |
| Authoring format | Markdown, reStructuredText, AsciiDoc | Plain-text, diffable source |
| API reference generation | Doxygen (C++), Sphinx + autodoc (Python), rosdoc2 (ROS 2) | Generate reference docs from code annotations |
| Diagram-as-code | Mermaid, PlantUML, Graphviz DOT | Version-controlled, diffable diagrams |
| Static site generation | MkDocs, Sphinx, Docusaurus | Build browsable documentation sites from source |
| Linting | markdownlint, Vale, remark-lint | Enforce style and catch structural errors |
| CI/CD integration | GitHub Actions, GitLab CI, Jenkins | Automate build, link-check, and deployment on merge |

### A Representative Pipeline

```mermaid
flowchart TD
    A[Developer edits code + docs in same branch] --> B[Pull Request opened]
    B --> C[CI: Lint Markdown/RST]
    B --> D[CI: Generate API reference from source]
    B --> E[CI: Validate internal links and schema references]
    C --> F{All checks pass?}
    D --> F
    E --> F
    F -->|Yes| G[Peer review]
    F -->|No| H[Fail build, request fixes]
    G -->|Approved| I[Merge to main]
    I --> J[CI/CD: Build static documentation site]
    J --> K[Deploy versioned docs matching release tag]
```

### Example: ROS 2 Package Documentation Pipeline

A common pattern for ROS 2-based robotics packages combines in-source docstrings with `rosdoc2` (which wraps Sphinx and Doxygen) to produce a unified reference:

```plaintext
# In a ROS 2 Python node
class MotionController(Node):
    """
    Publishes velocity commands and enforces the fail-safe
    stop behavior defined in SW-014-02.

    Subscribes:
        /cmd_vel (geometry_msgs/msg/Twist): Target velocity

    Publishes:
        /motor_cmd (custom_msgs/msg/MotorCommand): Low-level
            actuator command

    Parameters:
        watchdog_timeout_ms (int, default=200): Maximum time
            without a /cmd_vel message before commanding zero
            velocity.
    """
```

Running `rosdoc2 build` in CI extracts this docstring alongside the package's `package.xml` metadata to generate a browsable HTML reference, automatically kept current because the documentation lives next to the implementation it describes and fails the build if docstring syntax is malformed.

### Diagram-as-Code in Practice

Storing diagrams as text (Mermaid or PlantUML source) rather than exported images allows:

- Diffing diagram changes in pull requests the same way code changes are diffed, so a reviewer can see exactly which relationship changed rather than needing to visually compare two exported PNGs.
- Regenerating diagrams automatically as part of the documentation build, eliminating the risk of an outdated exported image lingering in a document after the underlying architecture changes.

**Example** — a component diagram maintained as Mermaid source in the repository:

```mermaid
flowchart LR
    Perception --> Planning
    Planning --> Control
    Control --> Actuators
    Sensors --> Perception
    Control -.watchdog.-> EStop[Hardware E-Stop]
```

### Handling Non-Text-Native Artifacts

Robotics documentation sets typically include artifacts that do not fit naturally into a documentation-as-code workflow: CAD drawings, electrical schematics, and safety case documents originating from specialized tools. Common mitigation strategies:

- Storing exported, human-readable snapshots (PDF or SVG) of CAD/schematic revisions in the same version-controlled repository as the text documentation, even though the authoritative editable source remains in the specialized tool.
- Maintaining a manifest file that maps each non-text artifact's version/revision identifier to the corresponding software/firmware release, preserving traceability even where the artifact itself cannot be diffed at the text level.
- Where the specialized tool supports a text-based export format (e.g., KiCad's plain-text schematic format), preferring that format for version control over the tool's binary project file.

[Inference] Because full text-native version control is often impractical for CAD and electrical design artifacts, most robotics documentation-as-code implementations are hybrid systems — text-native for software-facing documentation, snapshot-and-manifest for hardware-facing artifacts — rather than fully uniform across the whole documentation set.

### CI Enforcement Examples

Typical automated checks applied to documentation pull requests:

1. **Link validation**: Detecting broken internal cross-references or dead external URLs before merge.
2. **Style/prose linting**: Enforcing terminology consistency (e.g., always "emergency stop," never "e-stop" and "kill switch" interchangeably) using a tool such as Vale with a custom style rule set.
3. **Schema/documentation consistency checks**: Verifying that every field in a message schema (e.g., a ROS 2 `.msg` file) has a corresponding description in the ICD, failing the build if a new field is added without documentation.
4. **Build verification**: Ensuring the documentation site builds without errors, since a broken build is treated as a merge blocker exactly like a broken unit test.

### Common Anti-Patterns

- **Wiki drift**: Maintaining a separate wiki disconnected from the code repository, where updates lag behind code changes because they require a separate, unreviewed edit process.
- **Documentation PRs without review**: Allowing documentation changes to bypass the review process applied to code, treating documentation as lower-stakes even when it describes safety-relevant behavior.
- **Manually copy-pasted API references**: Hand-maintaining reference material that could be auto-generated, guaranteeing eventual drift as the underlying code evolves.
- **Unversioned documentation output**: Publishing a single "latest" documentation site without version-tagged snapshots, making it impossible for a user running an older firmware version to find documentation matching their deployed system.

**Related Topics**

- Static site generators for technical documentation (MkDocs, Sphinx, Docusaurus)
- ROS 2 package documentation conventions (REP standards, rosdoc2)
- Interface Control Documents and schema-to-documentation consistency
- Traceability between requirements, code, and tests
- Configuration management for firmware and parameter versioning
- Diagram-as-code tooling (Mermaid, PlantUML, Graphviz)