## Version Control for Hardware and Software


### Overview

Version control for combined hardware/software (mechatronic) systems extends conventional source control practices to artifacts that do not natively fit a text-diff model: mechanical CAD assemblies, PCB layouts, FPGA bitstreams, and calibration data, alongside firmware and application software. Robotics platforms are inherently cross-domain, so a robust version control strategy must provide a single, consistent way to answer "what exact configuration of hardware and software was this behavior observed on?" — a question central to both debugging and safety certification traceability (see Configuration Management).

### The Cross-Domain Versioning Challenge

```mermaid
flowchart TD
    A[Mechanical CAD] -->|binary, no native diff| E[Version Control Strategy]
    B[PCB Design Files] -->|binary, schematic + layout| E
    C[FPGA/HDL Bitstreams] -->|binary, build-derived| E
    D[Firmware/Software Source] -->|text, native diff| E
    F[Calibration/Tuning Data] -->|structured data, schema-bound| E
    E --> G[Unified, Reproducible System Configuration]
```

**Key Points:**

- Software source code diffs cleanly under text-based version control (Git, Mercurial), enabling line-level history, blame, and merge.
- Mechanical CAD and PCB design files are typically stored as opaque binaries; most CAD tools do not merge concurrent edits, so file-locking or branching-with-manual-merge strategies replace automatic merge.
- Calibration and tuning data occupies a middle ground: often text-serializable (YAML/JSON) but semantically structured, benefiting from schema validation in addition to diffing.

### Software Version Control Practices

- **Branching model**: trunk-based development with short-lived feature branches is common in robotics software to minimize integration risk; release branches are cut at baseline points corresponding to hardware or certification milestones.
- **Commit-to-requirement traceability**: commit messages or PR metadata reference requirement/ticket IDs, supporting the traceability chain required by certification audits.
- **Reproducible builds**: pinned toolchain versions (compiler, SDK, ROS distribution) recorded alongside source, often via lockfiles or containerized build environments, so that a given commit hash can be rebuilt bit-for-bit.

### Hardware Version Control Practices

**Mechanical CAD:**

- Most CAD systems (SolidWorks, Fusion 360, Onshape) use proprietary binary formats; version control is typically handled via **vendor-specific PDM/PLM systems** (Product Data Management / Product Lifecycle Management) rather than generic Git, since these tools understand assembly reference structures and prevent silent breakage from concurrent edits.
- Where Git is used for CAD (e.g., with Git LFS for large binary files), a **file-locking discipline** (only one engineer edits a given file at a time) substitutes for merge, since binary diffs are not human-reviewable.
- Exported neutral formats (STEP, STL) are versioned as build artifacts derived from the native CAD source, analogous to compiled binaries in software.

**PCB Design:**

- Schematic and layout files are versioned similarly to CAD, though some modern EDA tools (KiCad) store designs in more diff-friendly text formats, partially enabling textual review of schematic changes.
- **Gerber files** (manufacturing output) and **BOM exports** are versioned as immutable, timestamped release artifacts tied to a specific board revision — never hand-edited independently of the source design.

**FPGA/HDL:**

- HDL source (VHDL/Verilog) versions like software source (text-diffable).
- Synthesized bitstreams are build artifacts, versioned alongside the toolchain version and constraint files used to produce them, since bitstream reproducibility depends on the exact synthesis tool version.

### Unified Versioning Architecture

```mermaid
flowchart LR
    subgraph Software Repo
        S1[Firmware Source]
        S2[Application Source]
        S3[Build Scripts]
    end
    subgraph Hardware Repo / PDM
        H1[Mechanical CAD]
        H2[PCB Design]
        H3[BOM]
    end
    subgraph Data Repo
        D1[Calibration Tables]
        D2[Tuning Parameters]
    end
    S1 --> M[System Manifest]
    S2 --> M
    H1 --> M
    H2 --> M
    D1 --> M
    M --> R[Reproducible System Release: vX.Y.Z]
```

### Example: System Release Manifest

A manifest ties independently-versioned domains together into a single, reproducible system revision — the practical mechanism by which "what exact configuration produced this behavior" is answered:

```yaml
system_release: v3.4.0
released: 2026-09-15
components:
  firmware:
    repo: batac-arm-firmware
    commit: 7a1e4c9
    toolchain: arm-none-eabi-gcc-12.2
  application_software:
    repo: batac-arm-control
    commit: f03b21a
    ros_distro: jazzy
  mechanical_cad:
    pdm_revision: ARM-ASM-014-Rev-G
  pcb:
    board_revision: CTRL-PCB-v2.3
    gerber_release: 2026-08-30
  calibration_data:
    schema_version: "1.2"
    file_hash: sha256:c91f2a...
```

**[Inference]** Not all robotics programs formalize a system manifest as a distinct artifact; smaller teams sometimes rely on tagged releases in each repository plus documented compatibility notes, but this substitutes convention for an explicit, machine-checkable cross-domain link and is more error-prone as team size and hardware revision count grow.

### Branch and Tag Strategy Across Domains

| Domain | Branching Convention | Tagging Convention |
| --- | --- | --- |
| Firmware/Software | `main`, `release/x.y`, `feature/*` | `vX.Y.Z` semantic version tags |
| PCB | Revision letters (Rev A, B, C...) per board spin | Gerber release tied to revision letter |
| Mechanical CAD | PDM workspace/branch per major assembly change | Formal ECR/ECO (Engineering Change Request/Order) number |
| Calibration data | Environment-specific branches (per robot unit, if unit-specific) | Schema version + content hash |

### Change Coordination Across Domains

```mermaid
flowchart TD
    A[Hardware Revision Proposed] --> B[Engineering Change Request - ECR]
    B --> C{Affects Software Interface?}
    C -->|Yes| D[Update relevant Interface Control Document]
    C -->|No| E[Hardware-only change]
    D --> F[Coordinate Firmware/Software Update]
    F --> G[Joint Integration Test]
    E --> H[Board Revision Released]
    G --> H
    H --> I[Update System Release Manifest]
```

### Common Pitfalls

- **Binary merge conflicts on CAD files**: attempting concurrent edits on shared CAD assemblies without file-locking, resulting in silent loss of one engineer's changes.
- **Orphaned calibration data**: tuning parameters updated in the field without a corresponding version bump or commit, breaking the link between deployed behavior and its recorded configuration (a direct instance of configuration drift).
- **Toolchain drift**: rebuilding firmware or synthesizing an FPGA bitstream with an unpinned or upgraded toolchain version, producing a functionally different artifact from the same nominal source version — a particular risk for safety certification, where the certified artifact must be exactly reproducible.
- **Missing manifest-level traceability**: versioning each domain independently without a manifest or equivalent mechanism binding them into a coherent system revision, making root-cause analysis of field issues difficult when hardware and software revisions have diverged independently.

### SVG: Cross-Domain Release Binding (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #33475b; stroke-width: 1.5; }
.manifest { fill: #fdf3d8; stroke: #8a6d1a; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #1a1a1a; }
.arrow { stroke: #33475b; stroke-width: 1.2; marker-end: url(#arrow6); }
.title { font-family: monospace; font-size: 13px; fill: #1a1a1a; font-weight: bold; }
\</style\>
<text x="10" y="20" class="title">Cross-Domain Release Binding (svg_diagram)</text>
<rect x="10" y="40" width="140" height="40" class="box" />
<text x="20" y="65" class="lbl">Firmware @7a1e4c9</text>
<rect x="10" y="100" width="140" height="40" class="box" />
<text x="20" y="125" class="lbl">PCB Rev G</text>
<rect x="10" y="160" width="140" height="40" class="box" />
<text x="20" y="185" class="lbl">Calib. hash c91f2a</text>
<rect x="280" y="100" width="180" height="50" class="manifest" />
<text x="295" y="130" class="lbl">System Manifest v3.4.0</text>
<rect x="540" y="100" width="150" height="50" class="box" />
<text x="555" y="130" class="lbl">Deployed Robot Unit</text>
<line x1="150" y1="60" x2="275" y2="115" class="arrow" />
<line x1="150" y1="120" x2="275" y2="125" class="arrow" />
<line x1="150" y1="180" x2="275" y2="135" class="arrow" />
<line x1="460" y1="125" x2="535" y2="125" class="arrow" />
</svg>

**Next Steps:**

- Product Data Management (PDM) / Product Lifecycle Management (PLM) system selection and workflows
- Reproducible build systems for firmware and FPGA bitstreams
- Engineering Change Request (ECR) / Engineering Change Order (ECO) processes
- Git LFS and file-locking strategies for binary CAD/PCB artifacts
- System release manifest schema design and automated cross-domain consistency checking