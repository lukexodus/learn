## Configuration Management Across Software and Hardware Revisions

Quick note: I'm skipping the ISO 10218 item from earlier in this session rather than silently dropping it — happy to circle back if you'd like it regenerated with current standard figures checked via search.


### Conceptual Overview

Configuration management across software and hardware revisions is the discipline of tracking, controlling, and correlating the exact state of every element that composes a system at a given point in time — source code versions, compiled binaries, firmware images, hardware board revisions, calibration data, and configuration parameters — so that any deployed unit's complete composition can be reconstructed, reproduced, and reasoned about after the fact. In robotics specifically, this discipline is more demanding than in pure-software systems because a single deployed robot is a composite of independently-evolving elements: mechanical and electrical hardware revisions, firmware for multiple embedded subsystems, a software stack with its own versioning, and calibration or tuning parameters specific to that individual unit — and correctly correlating all of these is frequently what determines whether a field issue can be reproduced and diagnosed at all.

**Key Points**

- The central artifact of hardware-software configuration management is the **configuration baseline** (or "as-built" record) — the specific, recorded combination of hardware revision, firmware version, software version, and calibration data that together define exactly what a particular unit actually is at a given point in its life, distinct from what the design documentation says it *should* be.
- A recurring theme across robotics configuration management is that hardware and software evolve on different timescales and through different change processes (a PCB revision might happen a handful of times over a product's life; software may deploy weekly), yet a specific software version's correct behavior is frequently contingent on assumptions about which hardware revision it runs on — making the *correlation* between these independently-versioned elements, not just the tracking of each independently, the actual point of the discipline.

### The Configuration Item and Baseline Concept

```mermaid
flowchart TD
    A[Configuration Items] --> B[Hardware: PCB revision,<br/>mechanical assembly revision,<br/>component BOM version]
    A --> C[Firmware: per-subsystem<br/>firmware version<br/>motor controller, sensor board]
    A --> D[Software: application version,<br/>OS/middleware version,<br/>dependency versions]
    A --> E[Calibration/Config Data:<br/>per-unit sensor calibration,<br/>tuned control parameters]
    B --> F[Configuration Baseline:<br/>the specific combination<br/>that defines 'unit X as of date Y']
    C --> F
    D --> F
    E --> F
```

**Key Points**

- A **configuration item (CI)** is any individually-tracked element whose version matters to the system's correct or reproducible operation — not every component needs to be a tracked CI; the practical discipline lies in identifying which elements' specific version genuinely affects behavior, reproducibility, or safety, since tracking every conceivable detail at excessive granularity creates unsustainable record-keeping overhead without proportionate benefit.
- Establishing a baseline (often at key lifecycle milestones — design release, manufacturing release, a specific field deployment) creates a recorded, frozen reference point against which subsequent changes can be tracked as deltas, rather than requiring every historical state to be independently and separately fully documented.

### Correlating Hardware Revisions with Compatible Software/Firmware

**Key Points**

- Because a given software or firmware version is frequently written against specific assumptions about the hardware it runs on (a sensor's specific I2C address changed in a board revision, a motor driver's PWM frequency range differs between component substitutions), a robust configuration management scheme maintains an explicit **compatibility matrix** — a recorded mapping of which software/firmware versions are validated and supported against which hardware revisions — rather than assuming, without verification, that a software update is universally hardware-revision-agnostic.
- A common and consequential failure mode this compatibility matrix exists to prevent is deploying a software update to a fleet containing a mix of hardware revisions, where the update was developed and tested against only the newest revision, without an explicit process step confirming compatibility with older revisions still present and in active service across the fleet — a fleet inventory (tracking both software version and hardware revision per unit, connecting directly to the fleet inventory concept from vulnerability management practice) is the prerequisite data needed to even identify which units would be affected by such a mismatch before deployment.

```mermaid
flowchart LR
    A[Hardware Rev A] --> C{Compatibility Matrix}
    B[Hardware Rev B] --> C
    C --> D[Software v2.1: Rev A only]
    C --> E[Software v2.2: Rev A + Rev B]
    C --> F[Software v3.0: Rev B only,<br/>requires new sensor driver]
```

### Version Control for Hardware Design Artifacts

**Key Points**

- Hardware design files (PCB schematics and layouts, mechanical CAD models, bill of materials) benefit from version control discipline analogous to software source control, but with distinct tooling considerations: binary CAD file formats generally don't diff or merge meaningfully under conventional text-based version control (Git), which has led to the adoption of specialized PLM (Product Lifecycle Management) systems, EDA-tool-native version control features, or Git-based workflows paired with export-to-text formats (like KiCad's largely text-based file formats) specifically chosen to make hardware version history more tractable within familiar software version control tooling.
- Unlike software, where a "release" typically corresponds cleanly to a specific commit or build artifact, a hardware revision's release is entangled with **manufacturing lead time and inventory** — an already-manufactured batch of a prior hardware revision may remain in active use or in inventory for a substantial period after a newer revision's design is finalized, meaning "current hardware revision" in a configuration management sense must distinguish between the *latest designed* revision and the *actually deployed* revision(s) still present in the field, which can lag considerably behind the design's leading edge.

### Firmware Versioning Across Multiple Embedded Subsystems

**Key Points**

- A single robot commonly contains firmware for several independently-versioned embedded subsystems (a motor controller, a sensor interface board, a power management module), each potentially from a different vendor or internal team with its own release cadence — configuration management for such a system must track each subsystem's firmware version independently while also recording which *combination* of these independent versions constitutes a validated, tested configuration, since firmware subsystems interacting incorrectly across version boundaries (a protocol change on one side not yet matched on the other) is a realistic and recurring integration failure mode.
- Semantic versioning (or an equivalent structured versioning scheme) applied consistently across these independently-versioned subsystems, combined with clearly documented compatibility ranges (subsystem A version 2.x is compatible with subsystem B versions 1.4 through 1.7), gives downstream integrators and field technicians a tractable way to reason about valid combinations without needing to consult an engineer for every possible pairing.

### Calibration and Per-Unit Configuration Data

**Key Points**

- Distinct from software and firmware version (which is typically identical across many units of the same product), **calibration data** (sensor offset corrections, mechanical alignment parameters, tuned control-loop gains specific to manufacturing tolerances of that individual unit) is inherently per-unit and must be tracked as part of that specific unit's configuration baseline rather than as a fleet-wide software version — losing or incorrectly associating a unit's calibration data with a different unit (or overwriting it during a software update that wasn't designed to preserve it) is a distinctive robotics configuration management failure mode with no close analogue in typical enterprise software deployment.
- Configuration management practice should explicitly define whether and how calibration data survives a software or firmware update — a deliberate design decision (calibration data stored in a separate, update-persistent partition or storage location, explicitly excluded from the software update's file manifest) rather than an incidental behavior discovered only when a routine software update unexpectedly wipes a unit's carefully-established calibration and requires an unplanned recalibration procedure.

```mermaid
flowchart TD
    A[Software/Firmware Update<br/>Package] --> B{Update process}
    B --> C[Application code:<br/>overwritten]
    B --> D[OS/middleware:<br/>overwritten]
    B --> E[Calibration partition:<br/>explicitly preserved,<br/>not touched by update]
```

### Tooling: PLM, PDM, and Integrated Hardware-Software Traceability

**Key Points**

- **Product Lifecycle Management (PLM)** and **Product Data Management (PDM)** systems are the class of tooling purpose-built for managing hardware configuration items, revisions, and their approval workflows, and mature robotics organizations increasingly seek integration between these hardware-focused systems and the software-focused version control and CI/CD tooling already covered elsewhere in this material — the goal being a single, cross-referenced source of truth for "what exactly constitutes unit serial number X, as of this date" spanning both domains, rather than two separate systems of record that require manual reconciliation whenever a cross-domain question (does this software version work with this hardware batch) arises.
- [Inference] Full, seamless PLM-to-software-CI/CD integration remains an area of active tooling development across the industry rather than a fully standardized, universally adopted practice, and many robotics organizations in practice maintain some degree of manual or semi-automated reconciliation between hardware PLM records and software version control systems, with the maturity of this integration varying considerably by organization size and engineering resourcing.

### Common Pitfalls

- **No recorded compatibility matrix between hardware revisions and software/firmware versions**: deploying a software update fleet-wide without having explicitly verified and documented its compatibility with every hardware revision actually present in the deployed fleet risks introducing failures specific to older-revision units that testing (conducted only against newer hardware) never exercised.
- **Treating hardware CAD files as unmanaged, ad hoc shared files**: without version control discipline analogous to software practice, hardware design changes lack the change history, attribution, and rollback capability that a mature software team takes for granted, making it difficult to answer "what changed between this revision and the last" or to safely revert an unsuccessful design change.
- **Confusing "latest designed hardware revision" with "actually deployed hardware revision"**: assuming the fleet uniformly reflects the newest hardware design, when in practice manufacturing lead time and inventory mean older revisions remain deployed and in service, can lead to software updates or field guidance that implicitly assumes hardware characteristics not actually present on a meaningful portion of the fleet.
- **Software updates that inadvertently overwrite per-unit calibration data**: failing to explicitly design update packages to preserve calibration and per-unit configuration data separately from the general software/firmware payload can result in a routine, otherwise-successful update silently degrading a unit's operational accuracy until a recalibration is performed, with the connection to the update sometimes not immediately obvious to the technician investigating the resulting performance issue.
- **Firmware subsystem version combinations deployed without integration validation**: updating one embedded subsystem's firmware independently of others it interacts with, without validating the resulting combination against a maintained compatibility range, risks protocol or interface mismatches that individual subsystem-level testing would not surface.
- **Configuration baselines not established or recorded at key lifecycle milestones**: without a deliberately captured baseline at points like manufacturing release or specific field deployment, reconstructing "what exactly was this unit's full configuration when the field issue was reported" after the fact becomes a difficult, error-prone forensic exercise rather than a straightforward baseline lookup.

**Related Topics**

- Product Lifecycle Management (PLM) and Product Data Management (PDM) tooling for hardware configuration control
- Semantic versioning and compatibility range documentation across independently-versioned embedded subsystems
- Fleet inventory systems correlating per-unit hardware revision, software version, and calibration state
- A/B partition update architecture and calibration data preservation strategies
- Engineering change management (ECM/ECO processes) bridging hardware and software release coordination