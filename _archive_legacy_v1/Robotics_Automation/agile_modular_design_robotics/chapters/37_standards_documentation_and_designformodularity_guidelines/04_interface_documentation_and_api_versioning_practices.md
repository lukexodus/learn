## Interface Documentation and API Versioning Practices


### Overview

Interface documentation and API versioning practices are the operational mechanisms that make design-for-modularity heuristics enforceable in practice. A module boundary is only as stable as its documented contract and the discipline applied when that contract changes. In robotics, this spans mechanical interface drawings, electrical pinout specifications, and software/firmware API and message-schema versioning — each with different change frequencies and different consequences for breaking changes.

### Why Interface Documentation Matters More in Robotics

**Key Points**

- A software-only team can often infer an API's behavior by reading source code; a mechanical or electrical interface has no equivalent fallback — the physical part must be documented explicitly, since it cannot be introspected at compile time or via a debugger
- Consumers of an interface are frequently on different disciplinary teams with different tooling (CAD packages, embedded IDEs, high-level language runtimes), so documentation must be discipline-agnostic and centrally accessible rather than embedded only in one team's native toolchain
- Interface changes propagate asymmetric costs: a breaking software API change costs a recompile and re-test; a breaking mechanical interface change can cost a full re-fabrication cycle measured in days to weeks

### The Interface Control Document (ICD) as the Core Artifact

**Key Points**

- An ICD formally specifies a module's mechanical envelope, electrical signal characteristics, and software message format/API in a single version-controlled document, serving as the authoritative contract between the module's producer and its consumers
- ICDs should live in version control alongside the code or CAD they describe, not in an informal wiki page or chat thread, so that changes are tracked with the same rigor as source code changes
- Each ICD entry should specify not just the current interface value but the *rationale* for the current specification, since future engineers evaluating whether a change is safe need to understand why a boundary was drawn where it was

**Example** ICD table entry for a sensor interface:

| Field | Value |
| --- | --- |
| Interface name | `lidar_pointcloud_v2` |
| Mechanical envelope | 80mm × 80mm × 45mm, M3 bolt pattern, per drawing REV-C |
| Electrical interface | USB 3.0, 5V/2A max draw |
| Data format | PointCloud2 message, 10Hz nominal |
| Coordinate frame | `lidar_link`, x-forward, z-up, per REP-105 convention |
| Version | 2.1.0 |
| Owner | Perception team |
| Last reviewed | Sprint 34 |

### Software/Firmware API Versioning Practices

#### Semantic Versioning (SemVer)

**Key Points**

- Semantic versioning uses a `MAJOR.MINOR.PATCH` scheme: MAJOR increments on incompatible/breaking API changes, MINOR increments on backward-compatible new functionality, and PATCH increments on backward-compatible bug fixes
- Applying SemVer to internal robotics APIs (not just published libraries) gives consuming teams a fast, unambiguous signal of whether an upgrade requires code changes on their side, without needing to read a changelog in full
- Message schemas (e.g., ROS message/service/action definitions) should be versioned with the same discipline as code APIs, since a schema change is functionally a breaking API change even if no function signature changed

```mermaid
flowchart LR
    A[v1.2.3: Patch] -->|Bug fix, no interface change| B[v1.3.0: Minor]
    B -->|New optional field added| C[v2.0.0: Major]
    C -->|Field removed or renamed - breaking| D[Consumers must update]
```

#### Interface Versioning Strategies

**Key Points**

- **Parallel version support**: a producer publishes both `v1` and `v2` of a message/API simultaneously for a defined deprecation window, allowing consumers to migrate on their own schedule rather than being forced to update in lockstep with the producer
- **Schema evolution rules**: many teams adopt an explicit rule set for what constitutes a non-breaking schema change (e.g., adding a new optional field with a default value) versus a breaking one (removing a field, changing a field's type or units), so that engineers can self-assess compatibility before proposing a change
- **Deprecation notices with sunset dates**: a deprecated interface version should carry an explicit sunset date and a required migration path documented alongside the deprecation notice, rather than being silently removed
- **Version negotiation at runtime**: some systems implement a handshake where a consumer and producer exchange supported version numbers at connection time, failing gracefully (with a clear error) rather than silently misinterpreting a mismatched schema

### Interface Change Review Process

Interface changes to a stable, consumed API should go through a lightweight RFC-style review before implementation, not be merged unilaterally by the owning team.

**Key Points**

- A minimal RFC template includes: proposed change, rationale, affected consumers, backward-compatibility assessment, and migration plan
- Review attendees should include a representative from every discipline/team currently consuming the interface, identified from the ICD's documented ownership/consumer list
- Approved changes trigger an ICD update and a version bump in the same change set, keeping the document and the actual interface synchronized

```mermaid
flowchart TD
    A[Proposed Interface Change] --> B[RFC: rationale + affected consumers]
    B --> C{Breaking Change?}
    C -->|Yes| D[Major version bump + deprecation window]
    C -->|No| E[Minor/patch version bump]
    D --> F[Update ICD + notify consumers]
    E --> F
```

### Mechanical and Electrical Interface Documentation Practices

**Key Points**

- Mechanical interfaces are documented via dimensioned drawings with explicit tolerances and datum references, not solely via a single reference CAD assembly, since a downstream vendor or team may need to manufacture to the drawing without access to the original CAD model
- Electrical interfaces are documented with signal-level specifications (voltage, current, timing), not just a schematic symbol, since a schematic alone does not convey operating limits or protection requirements
- Both mechanical and electrical ICD entries should carry a revision letter/number (e.g., "per drawing REV-C") synchronized with the document's own version history, mirroring software SemVer conventions even though the underlying artifact is physical

### Documentation Formats and Tooling

| Artifact Type | Common Format | Version Control Approach |
| --- | --- | --- |
| Mechanical ICD | Dimensioned drawings (PDF/STEP export) + tolerance tables | PDM (Product Data Management) system or CAD-specific VCS |
| Electrical ICD | Schematic + signal specification tables | Git-tracked markdown/reStructuredText alongside schematics |
| Software API | OpenAPI/interface definition language (IDL) files | Git-tracked, tied to package version |
| Message schema | `.msg`/`.srv`/`.action`-equivalent definition files | Git-tracked, versioned alongside the package that defines them |
| Cross-domain ICD summary | Unified markdown/wiki page linking to domain-specific artifacts | Git-tracked, single source of truth for interface ownership |

### Common Anti-Patterns

**Key Points**

- **Documentation drift**: the ICD is updated inconsistently with the actual interface, so consumers trust a document that no longer reflects reality — mitigated by requiring the ICD update and the interface change to land in the same reviewed change set
- **Breaking changes without a major version bump**: silently modifying a "minor" version in a way that actually breaks consumers erodes trust in the versioning scheme itself and causes consumers to distrust all future minor-version upgrades
- **No deprecation window**: removing an old interface version immediately upon introducing a new one forces synchronous migration across all consuming teams, reintroducing the tight coupling that versioning was meant to avoid
- **Interface documented only in one discipline's native tool**: a mechanical interface documented only inside a CAD file that other disciplines cannot open effectively means the interface is undocumented from their perspective
- **No designated interface owner**: without an accountable owner, proposed changes have no clear approver, and consumer notification becomes ad hoc rather than systematic

### SVG Diagram: Versioned Interface Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Interface Version Lifecycle (svg_diagram)</text>
<rect x="30" y="60" width="140" height="50" rx="6" fill="#4A90D9" />
<text x="100" y="90" text-anchor="middle" font-size="11" fill="white">v1 Active</text>
<rect x="220" y="60" width="140" height="50" rx="6" fill="#4A90D9" />
<text x="290" y="82" text-anchor="middle" font-size="11" fill="white">v1 Deprecated</text>
<text x="290" y="98" text-anchor="middle" font-size="9" fill="white">v2 Active (parallel)</text>
<rect x="410" y="60" width="140" height="50" rx="6" fill="#B94A4A" />
<text x="480" y="90" text-anchor="middle" font-size="11" fill="white">v1 Sunset</text>
<rect x="600" y="60" width="100" height="50" rx="6" fill="#4AA95C" />
<text x="650" y="90" text-anchor="middle" font-size="11" fill="white">v2 Only</text>
<line x1="170" y1="85" x2="220" y2="85" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="360" y1="85" x2="410" y2="85" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="550" y1="85" x2="600" y2="85" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
<text x="360" y="160" text-anchor="middle" font-size="11">Deprecation window: consumers migrate during "v1 Deprecated" phase</text>
</svg>

### Checklist: Interface Documentation Readiness

- [ ] Every consumed interface has a corresponding ICD entry under version control
- [ ] The ICD specifies mechanical/electrical/software fields as applicable, not just the fields relevant to the originating discipline
- [ ] A designated owner is recorded for each interface
- [ ] A version number (SemVer or equivalent) is attached to the interface, not just to the enclosing package
- [ ] A documented process exists for proposing, reviewing, and approving interface changes before implementation
- [ ] Breaking changes carry an explicit deprecation window and migration guidance
- [ ] The ICD and the actual interface implementation are updated within the same reviewed change set

**Related Topics**

- Design-for-modularity heuristics and checklists
- Managing dependencies between disciplines within a sprint
- Modular Open Systems Approach (MOSA) principles
- Industry standardization efforts: ROS-Industrial and open hardware initiatives
- Hardware abstraction layers and driver architecture patterns
- Deprecation and backward-compatibility strategies for long-lived robotics platforms